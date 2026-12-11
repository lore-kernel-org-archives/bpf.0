Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994592;
	b=juWK0PGKEG0Ywi693ngRwuCihH80wuKG0mVXPKBtiMydGbI7hZF2ctv7dIDxJZaKA4vA
	 HV57sJn7fqAbSEsNbHj7p2+9q3sZXL7cqRXQwX0hQJEjq19JEKCpZIJ1JY6X7RvGNgESj
	 hyBUGnz1metCRUgWaupOC0tvCP9ESuZLg/akS8e2j4PGyoZv0dFkJO3c6dUC14B35h1lE
	 rqe96bzCdh+hbWpgEyL+fZsNdcpPskm6QfrrBJcV9BtaoSWVJUxv2OJrd3JPr0BXf81ey
	 F7SunJMNv0P5teYcJf0uYH70eS0dohvQ1NHRm0or3C0eElq8gYp7sc5H1VTtNRwOOVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F9JjBMZl2CHDqpjsAU/hJ/vT7wdeUgrZQdge1xbrHUM=;
	b=gTsMhb1gaiWEIp3iwJR2YL19dswg08UNawf+SpYZ77jK3lX3H08whXtrW2006B5yHn/3
	 IqlELK0dOQSdkpHEBbPx/7ML8n6t1hdr6aqi8iuz8JKgg8TNdZG4NcItZMAARK4aGBr4F
	 GvzUP9iOALnBfCbDCR206W0cmOHgd7tyl+CatUoLlGcY636QCgNiUD1hVGvY8y2/JbZz7
	 42ZcI4Yy7RwIfJp1emCjsrsXl4rNnLyJQMMIHosLDZbIL84+3j/8Krot+elWQcwM8yKBN
	 QfKl7Jgd7Q9Jc0PEsbRQcHOxIPBtbUdbpbBTiFEfC26j0zo8vUXneC50TD5MS8RfWLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g06Yfaso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B28E606A336
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g06Yfaso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4081F0092B;
	Fri, 11 Dec 2026 13:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994591;
	bh=F9JjBMZl2CHDqpjsAU/hJ/vT7wdeUgrZQdge1xbrHUM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=g06Yfaso4aTbS+eBWSy+yzFQkS5tp6xVxQm4g3L0x0E8k/+i7Oc0jP2aoaTveOPvi
	 fphn7R1gHSXRV0LDbzrz7MbD2voljLNBI6CF9tUT6cfw47eseCBozk31uGN3g8YbuL
	 YPJ84Ww2Sr0BD39DWJnSWCQ+jISxnW0xcwCBTYm23eFdpsO1PmSBw98sTJIpR6GJOE
	 akV7UejTKjTqDA4X7fSNMfMSCbTLLkYxledGQ94+L/vIVF+FuFQf8LqvGtFkJCB3Qo
	 A81oEstcO56H7Xxczruc7Lv6FvS23d7/seo7OPgtcA6AmARtFvXJI49IVDwnCBcnCH
	 1qqBoRWurCy4A==
Message-ID: <sashiko-outbox-263470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 07/15] net: support XDP multi links
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolay Aleksandrov" <razor@blackwall.org>, bpf@vger.kernel.org
In-Reply-To: <20261211123044.4037985-8-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-8-razor@blackwall.org>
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
Date: Fri, 11 Dec 2026 13:09:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: xdp_mprog_install() duplicates wrapper entries in XDP
  BPF dispatcher
- [Medium] net: xdp_mprog lifecycle runs multiple RCU waits and text
  pokes under RTNL
--

commit c59c5a8b8364348b07f56d44cb81c72df41578ef
Author: Nikolay Aleksandrov <razor@blackwall.org>

net: support XDP multi links

This patch adds support for attaching multiple XDP programs to a device
using BPF_XDP_INGRESS links.  Each device and mode runs the chain through
a wrapper program installed via XDP_SETUP_PROG.

> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
> new file mode 100644
> index 0000000000000..bc59e6045b0b3
> --- /dev/null
> +++ b/net/core/xdp_mprog.c

[ ... ]

> +static void xdp_mprog_publish(struct xdp_mprog *chain,
> +			      const struct xdp_mprog_snapshot *next)
> +{
> +	const struct xdp_mprog_snapshot *old;
> +
> +	old =3D rcu_replace_pointer_rtnl(chain->active, next);
> +	if (old !=3D &xdp_mprog_empty)
> +		synchronize_net();
> +	bpf_prog_change_xdp(old->image, next->image);
> +	if (old->image)
> +		bpf_mprog_image_free(old->image);
> +}

[Severity: Medium]
Can xdp_mprog_publish() cause O(N) rtnl_lock() stalls and cross-CPU IPI
storms during batch device unregistration?

Because rtnl_lock() is held, synchronize_net() escalates to
synchronize_rcu_expedited(), and bpf_prog_change_xdp() then runs a
static_call text poke plus a full synchronize_rcu() in
bpf_dispatcher_update().

During batch teardown (unregister_netdevice_many_notify() ->
dev_xdp_uninstall() -> xdp_mprog_destroy()), each device runs up to three
synchronous RCU waits and two text pokes under rtnl_lock(), stalling
networking control-plane operations linearly with device count.

Every attach, update, and detach also pays both waits under rtnl_lock().
Because bpf_mprog_image_free() defers freeing via call_rcu(), could
snapshot slot reuse use polled RCU grace periods instead of calling
synchronize_net() unconditionally?

> +
> +static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode m=
ode,
> +			     struct xdp_mprog *chain,
> +			     const struct xdp_mprog_snapshot *next,
> +			     struct netlink_ext_ack *extack)
> +{
> +	u32 flags =3D mode =3D=3D XDP_MODE_SKB ? XDP_FLAGS_SKB_MODE :
> +					   XDP_FLAGS_DRV_MODE;
> +	int err;
> +
> +	chain->wrapper->aux->xdp_has_frags =3D mode =3D=3D XDP_MODE_DRV &&
> +					    next->progs[0]->aux->xdp_has_frags;
> +	/* RX can enter the wrapper before XDP_SETUP_PROG returns */
> +	rcu_assign_pointer(chain->active, next);
> +	err =3D dev_xdp_install(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
> +			      flags, chain->wrapper);
> +	if (err) {
> +		xdp_mprog_publish(chain, &xdp_mprog_empty);
> +		return err;
> +	}
> +	bpf_prog_change_xdp(NULL, next->image);
> +	dev->xdp_state[mode].mprog =3D chain;
> +	return 0;
> +}

[Severity: Medium]
Does xdp_mprog_install() waste global XDP dispatcher slots by registering
duplicate xdp_mprog_run entries for every device?

xdp_mprog_alloc() creates a distinct struct bpf_prog wrapper per device
and mode, all sharing wrapper->bpf_func =3D xdp_mprog_run.
xdp_mprog_install() registers both chain->wrapper (via dev_xdp_install())
and next->image in the 48-slot XDP dispatcher.

bpf_dispatcher_find_prog() deduplicates only by struct bpf_prog pointer,
and arch_prepare_bpf_dispatcher() emits identical function pointers
without deduplication, so N devices consume 2*N slots.

At 24 interfaces, BPF_DISPATCHER_MAX is exhausted, demoting subsequent
multi-link images and newly attached legacy XDP programs host-wide to a
dispatcher miss and indirect call on every packet, while inflating branch
depth and I-cache footprint even below that limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211123044.4037=
985-1-razor@blackwall.org?part=3D7
