Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608976;
	b=o6eFtQmUMJ8+7117Eq5wtwYczXJ3l7jy2aXmYOBFJUjbMu0/ctZAGh3L0A/lsnQqvDWa
	 2rIbbp7cqqVBiWJk4Sc/7A10UDqQAMPxqPfYpzOwaDpgRPPjOYrl0Ohnhv//3vvMz8DcJ
	 DG6aiZ/XY/d/TSZ0AuB9gyJIt6awiK4Hsy5vg/b/CsdPcV/vqiOxRRTlPqVc3PSqj4I1Y
	 pvaazy3O60vdbbBhTIglvEV/ZzULQqy15xHrbLq29wOYYVDneDZtC9+gGr+hO0FBBwgBq
	 fx6q9bXJtnyAx5e9tQWv+tz6gT6KCP5jFno72f/PwtYsjx5cjuWTVNMDbok6b67WlVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I5sOdZ8psYIQ4XWPc99zcL1OG96nndNhWYONZeoB2vY=;
	b=V68Mx0AzLb787q1+xOltFQg3zNM/D0J/TtsiWthwfeh85Eqjce3zCd0E298fIzMepvT/
	 Q0jGzzfn9yR0JDEpUQX8333T1Q21KBCd2GNf2vhG5c0QN2zMRcKr6iMmHwVvOtnd89zYf
	 YC/oUNE1fbs8ni2wN6gW1G24FMbMBuxCdIjLYWbVRE0JM+4saBdcuY6EnIaVR0aMiYAT0
	 2N5nGKhPe5uvWnMhh+kYtIduxCCNj8IXsVM4MCPLtjhwdqEicgnOASUsdoXKkR9vpEcRH
	 san0D25/pfCNqsnOoUD035bAVIVEQYlUwy/Pl3tc7jlf5W5+nP4qepCYmDOVf4dpV3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrWgLNaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8104606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 15:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrWgLNaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8535C1F000DB;
	Fri, 18 Dec 2026 15:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608976;
	bh=I5sOdZ8psYIQ4XWPc99zcL1OG96nndNhWYONZeoB2vY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UrWgLNaJapi+bpAtLronlp2ErpfxEIRSOt+7C/5Htnivjg/i2WWoMXPjsMo/dn8bJ
	 Hp07ttuxgMye4W9NOKIJIOF6fbb987dbSIyKwfFCzfZZUsXNuAJqUfsEdFUp4+VlPZ
	 5ujEI0Rn+r6e7iJorg6QHj98XgljhAkTYgO1ML2ctrxl9N8EMW0OTPiN22uKEl8CXd
	 CNF5T88AbmfGwJXzUoIDqWcmzuI7SZMt48+HIVY8NR4A66HEbNuowC+MHOBJKfW8cF
	 Sl9duHGCkBuIgKoxcn0tOa8ZWRWwAg1pK2ue0TfGh+H7vc//6RtHy4mMQbcmbuDCmk
	 gYqVWQYJYmEuA==
Message-ID: <sashiko-outbox-278095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v10 4/5] igb: keep the stack's Rx queues that still
 have an XSK pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261217154909.2455384-5-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
 <20261217154909.2455384-5-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:49:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: data race between igb_rtnl_resume_task() and system
  __igb_resume()
--

commit 1c1c9b6ef64075ba95336072ed5146089d7867b5
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: keep the stack's Rx queues that still have an XSK pool

This commit adds igb_set_real_num_queues() and calls it from __igb_open()
and igb_rtnl_resume_task() so that lowering queue counts keeps the stack's
real Rx queue count up to the highest queue that still has a zero-copy XSK
pool.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 8d6a0dee69e76..b769ce9b7a3e7 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4202,9 +4225,7 @@ static void igb_rtnl_resume_task(struct work_struct=
 *work)
> =20
>  	rtnl_lock();
>  	if (netif_running(adapter->netdev) && adapter->num_q_vectors) {
> -		if (netif_set_real_num_queues(adapter->netdev,
> -					      adapter->num_tx_queues,
> -					      adapter->num_rx_queues))
> +		if (igb_set_real_num_queues(adapter))
>  			netdev_err(adapter->netdev,
>  				   "error setting real queue count\n");
>  		/* PCI error recovery unlinks them, igb_up() links them again */

[Severity: Medium]
Can igb_rtnl_resume_task() race with system resume on adapter->num_q_vector=
s,
adapter->num_rx_queues, and adapter->num_tx_queues?

When pci_pm_suspend() runtime-resumes the device before igb_suspend(),
__igb_resume(dev, true) queues adapter->rtnl_resume_task on the non-freezab=
le
system_wq, and __igb_shutdown() does not cancel or flush it.

During system resume, device_resume_early() re-enables runtime PM while the
device is still RPM_ACTIVE, so pm_runtime_get_sync() returns immediately.
Since __igb_resume(dev, false) runs igb_init_interrupt_scheme() without
adapter->rpm_lock or rtnl_lock(), igb_rtnl_resume_task() runs concurrently:

CPU0 (system resume)              CPU1 (kworker)
device_resume_early()
  pm_runtime_enable(dev)
__igb_resume(..., false)
  igb_init_interrupt_scheme()
    igb_set_interrupt_capability()
      adapter->num_q_vectors =3D ...
                                  igb_rtnl_resume_task()
                                    pm_runtime_get_sync()
                                    rtnl_lock()
    igb_alloc_q_vectors() fails
      adapter->num_rx_queues =3D 0
      adapter->num_tx_queues =3D 0
                                    igb_set_real_num_queues() <-- data race

igb_set_real_num_queues() can then read zeroed counts on allocation failure
(causing netif_set_real_num_queues() to fail with -EINVAL) or transient MSI=
-X
counts before an MSI fallback.  Canceling adapter->rtnl_resume_task in
__igb_shutdown() would prevent it from racing with system resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217154909.2455=
384-1-antonio@mandelbit.com?part=3D4
