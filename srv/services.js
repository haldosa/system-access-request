const cds = require('@sap/cds');

module.exports = (srv) => {
  const CLOSED_STATUSES = ['APPROVED', 'REJECTED', 'EXPIRED'];

  srv.before('CREATE', 'AccessRequests', (req) => {
    req.data.status = 'PENDING';
  });

  srv.before('UPDATE', 'AccessRequests', async (req) => {
    const ID = req.data.ID || req.params?.[0]?.ID;
    if (!ID) return;

    const existing = await SELECT.one
      .from('leverx_hw_2.AccessRequests')
      .columns('status')
      .where({ ID });

    if (!existing) return;

    if ('status' in req.data && req.data.status !== existing.status) {
      req.reject(400, 'Status is controlled by the approval process and cannot be edited manually.');
    }

    if (CLOSED_STATUSES.includes(existing.status)) {
      req.reject(409, `Request cannot be changed because it is already ${existing.status}.`);
    }
  });

  srv.on('approve', 'AccessRequests', async (req) => {
    return changeStatus(req, 'APPROVED');
  });

  srv.on('reject', 'AccessRequests', async (req) => {
    return changeStatus(req, 'REJECTED');
  });

  async function changeStatus(req, decision) {
    console.log('USER:', req.user.id);
    console.log('IS ADMIN:', req.user.is('admin'));
    if (!req.user.is('admin')) {
      req.reject(403, 'Only admins can approve or reject requests.');
    }

    const ID = req.params?.[0]?.ID;

    if (!ID) {
      req.reject(400, 'Missing request ID.');
    }

    const tx = cds.tx(req);

    const existing = await tx.run(
      SELECT.one.from('leverx_hw_2.AccessRequests').where({ ID })
    );

    if (!existing) {
      req.reject(404, 'Access request not found.');
    }

    if (CLOSED_STATUSES.includes(existing.status)) {
      req.reject(409, `Request is already ${existing.status}.`);
    }

    const today = new Date().toISOString().slice(0, 10);

    await tx.run(
      UPDATE('leverx_hw_2.AccessRequests')
        .set({ status: decision })
        .where({ ID })
    );

    await tx.run(
      INSERT.into('leverx_hw_2.ApprovalHistory').entries({
        entryId: `${decision}-${Date.now()}`,
        decision,
        comments: req.data.comment || '',
        entryDate: today,
        request_ID: ID
      })
    );

    return tx.run(
      SELECT.one.from('leverx_hw_2.AccessRequests').where({ ID })
    );
  }
};