Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228975;
	b=Fw5KwWPtANVABoW6pevUMAtWFSLza3GuZ3GH42HKDaXaDUMUlDe0dg5n4UV52SRqL03M
	 aqY1g8A5zFE1QONF56vyUkZuIirr9G7t8TZ8uvFJ5kozX2Rw9bHSd9E4OPW/7sFcFyGLv
	 Ol505ZDBYXKaKwn88wYvSXFVuRif1+0WKmU2i8x+6yWQJS2krXPpcM7d1I6Xnky0LRsBq
	 yBhGTK8zNY4snaB1KGvOzkZLTpFhXqvUuxjkKko3QpRswri5401T1IJzQ1IEWBT0cToWM
	 w+TWRxTBEsC3EyKIuimIk6VqtgBoHuWF4iNlCc9c9UimCgwwOMyC2jy64s2vQqrzhyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228975;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SXsN95605LWehznah9+gDny1YFSSsj+GrpIUiTUVVJg=;
	b=KBFHxlJjh4xD/Opx7kQ/dfXL6j6fVPYjZ1WMebJV8X0r77niuzaNO5PDEOecpoNQlqIa
	 pWMtwlc+0t2sWbZum+Ye7VUlMoST/u/Bld4G+HusR2eCLZTBQtxw3idvH1D4pSI/A0zkF
	 FR7mKOR6Sc4RIHP0UAL99VmrZfjH+vMpAOsOr6nERx4chK0xESrfj1hhSt1YsszZ9XrQ3
	 IbMFqq0MPkIgqekrkEwx9X4oO247o2aHGe6fCkhan8Zqbh1nPLQdQH3OCCaZ4cg6oEFrp
	 dFWcXBW/MQU0ITBqJst1xIjRX83IHM7zYv0qi4y4BOtyfS+8Y2iP/hIcvcD3KHTBuwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIBjJ2qX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5913606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 20:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIBjJ2qX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57B9A1F000D9;
	Fri, 25 Dec 2026 20:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228975;
	bh=SXsN95605LWehznah9+gDny1YFSSsj+GrpIUiTUVVJg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LIBjJ2qXR9h0bUUWSsV1W95F5O8lyAhEAKJFmz63GiTVx53d/L+vP638hveieEqoM
	 ADb3ZdvEKU37cFEiVipK4Dc+V1pJ9MDjAnGdPMsci0Tz2mWym6IQraVT4U1GzfdlnA
	 VRMwu8ze0G1/u6bwl+O4iqe2DwMVZi0iWaiffzeLF6bIB+mWNDasZ7vsTEYrz27fS0
	 yogC9bwOHvqZ7MXNOHCKTP8uKRXaURUeIB0qTI0rGkAhQ/WuOchVxZOdY7hTMC2dkH
	 8tuNP2BDJY+pckHz63JobOlvGFwgbwLb0idSh6fq5FcXTem2nlZL+Zo2Z86+FEp/zp
	 L1WbL1lBrCLeg==
Message-ID: <sashiko-outbox-288422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: bound the header offset growth in
 __skb_vlan_pop()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiang Mei" <xmei5@asu.edu>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261224200247.3827792-1-xmei5@asu.edu>
References: <20261224200247.3827792-1-xmei5@asu.edu>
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
Date: Fri, 25 Dec 2026 20:02:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: unchecked __skb_vlan_pop() in DSA taggers leaves VLAN
  TCI uninitialized
- [Medium] net: dsa: unchecked __skb_vlan_pop() error leaves tag
  uninitialized
- [Low] net: skb_vlan_pop() mutates skb before returning -ERANGE on
  second pop
- [Low] net: commit message contradicts OVS drop behavior and caller
  error handling
--

commit a5e42a0779a9b96bec76251dd2ca2ea5c25bb879
Author: Xiang Mei <xmei5@asu.edu>

net: bound the header offset growth in __skb_vlan_pop()

This commit adds a headroom limit check in __skb_vlan_pop() that returns
-ERANGE if advancing skb->mac_header by VLAN_HLEN would exceed
SKB_MAX_RX_HEADROOM.

> pull headers without overflowing the offsets.  All three callers just
> propagate the error without interpreting it, so -ERANGE needs no caller
> change.

[ ... ]

> With the fix the pop is refused with -ERANGE and the upcall carries the
> 54-byte frame.

[Severity: Low]
Are these two descriptions accurate?

When pop_vlan() returns -ERANGE, do_execute_actions() frees the skb via
ovs_kfree_skb_reason() and returns the error immediately, so no userspace
upcall is sent and the frame is never reduced to 54 bytes.

Also, __skb_vlan_pop() and skb_vlan_pop() have more than three callers
and not all propagate -ERANGE: key_extract() converts parse_vlan() errors
to -ENOMEM, tcf_vlan_act() returns TC_ACT_SHOT, and DSA callers such as
dsa_8021q_rcv() and ocelot_rcv() ignore the return value.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c80..3d014312c3763 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6924,6 +6924,9 @@ int __skb_vlan_pop(struct sk_buff *skb, u16 *vlan_t=
ci)
>  		return -EINVAL;
>  	}
> =20
> +	if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM - VLAN_HLEN))
> +		return -ERANGE;
> +
>  	err =3D skb_ensure_writable(skb, VLAN_ETH_HLEN);
>  	if (unlikely(err))
>  		return err;

[Severity: Medium]
Can this new -ERANGE return break DSA RX taggers that ignore the return
value of __skb_vlan_pop()?

ocelot_rcv(), lan9303_rcv(), and dsa_8021q_rcv() call __skb_vlan_pop()
without checking its return value.  In ocelot_rcv(), pulling the 20-byte
tag after pushing ETH_HLEN advances skb->mac_header by 6 bytes, so an skb
that passes __netif_receive_skb_core() can still fail with -ERANGE.

When that happens, ocelot_rcv() leaves the in-band VLAN tag in place
while __vlan_hwaccel_put_tag() adds a duplicate tag.  In lan9303_rcv()
and dsa_8021q_rcv(), the stack output variable stays uninitialized.  All
three callers should check __skb_vlan_pop() and drop the skb on error.

[Severity: Medium]
Does returning -ERANGE before writing *vlan_tci cause lan9303_rcv() and
dsa_8021q_rcv() to read uninitialized stack memory when generic XDP is
attached to a DSA conduit?

__netif_receive_skb_core() checks SKB_MAX_RX_HEADROOM before calling
do_xdp_generic() -> bpf_prog_run_generic_xdp(), which can advance
skb->mac_header past SKB_MAX_RX_HEADROOM - VLAN_HLEN via
bpf_xdp_adjust_head() with no re-check before dsa_switch_rcv().

Before this patch, lan9303_rcv() could not fail __skb_vlan_pop() because
dsa_switch_rcv() unclones the skb and lan9303_rcv() pulls
LAN9303_TAG_LEN.  Now -ERANGE leaves lan9303_tag1 (or tci in
dsa_8021q_rcv()) unwritten, misrouting packets or leaking stack bytes.

[Severity: Low]
Can skb_vlan_pop() silently strip the outer VLAN tag before failing with
-ERANGE on the second __skb_vlan_pop() call?

On a double-tagged packet with skb_headroom(skb) at
SKB_MAX_RX_HEADROOM - VLAN_HLEN, skb_vlan_pop() removes the outer tag
and then fails with -ERANGE on the second __skb_vlan_pop() without
rolling back.

Because bpf_skb_vlan_pop() returns that error directly to the BPF program
without dropping the skb, a program that continues forwarding on error
will forward a packet that silently lost its outer VLAN tag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224200247.3827=
792-1-xmei5@asu.edu?part=3D1
