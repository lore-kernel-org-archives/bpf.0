Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725324;
	b=XqRlWWrc5HooVEb8IU4nLuiqeagDWJSU+1/Rqa0TPW8CciIWSNURXfIwpt5w5atCPfWc
	 F0OtBflsGuqInbplvtdoe5ZkMZjin4BOxOHXqNU9w/ZC2w5durgoGQJWCU4Jakmm2YTpL
	 AMyfSn0bdhH5p7+zRiuyfbWbDTxah3vljtaYoW15wLjYnLQblkMZ4P1GV1sRopzvY1qo+
	 YB+9yFwJNJK5pWAQRKwQQG8hvJtUqZtbHzo1w95cwDSwL5pRS7qcPL/X+9uk6lPaE5O5t
	 h+Boz+9bYRsWSyZhkuqeQ8g5vK2nq3l1nCxcH2g0ft3+ZObvWeGCml4Oesr6EItlooQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h8XdQMZ9li86Mvc8ZNk74/jAOqWF3Ze1O2GOz6XWBWw=;
	b=5AyOU7u+jugFDTPNB7a4qj4/ilYM6xwICLDtBAkoSLKHnapdDC8sIWKb9saDRdJqYGCH
	 uI68P2IosPTXaxKi5+51icl5LbFnkCWEJ8akxyWTNw17LptHG2SIkK8TriNaogX8eG0Zo
	 Je5n0zG8sjL0G704oHuTy30Y+bvLi4BHGl9vVFqD+8xqWA7T38wTn/v2I//fGFkd85HRj
	 t4zZ2wmh2ELmgLu04/h5bSFLi/2+0e8mDHcKotDa3eHVBf0xBAxQ5hVDbvuea8gu9Lb/M
	 C0NXVP7uiAb1X/BdHgIG0xvZawuamvnQM1d15Ytogimaw9C84fDu9zyQndtK0rotI3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M5pNYy/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9545606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 10:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5pNYy/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4572D1F00936;
	Tue,  8 Dec 2026 10:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725324;
	bh=h8XdQMZ9li86Mvc8ZNk74/jAOqWF3Ze1O2GOz6XWBWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M5pNYy/z/MDJUFAvCJmvQ7Zwrx6AXhJtGXsTqpNOpKk+wvkkQLOQflPyezqeVAPvh
	 tFSKMShcsxvdqfeif8g/MLhfRY2QmFlzaq4CqMSggFHWvhir8zYIBrT59Jxf7zPtZl
	 HNYR9c9ASiNVzEK3YJMszfa9a1WLedOTrfQ2JJhMpnr8FvPOrTW4B1Xza912B+Gxk6
	 BsM2dgKlWKVfifJseLI0/Qn6qTbEyeYgDI/usFzWjnNKt5D6jZNvKz/WoUR12g4ofB
	 o+bOlV6zP9IhlBf6gPqkpjbzzCXJC0Sxtnvx22X0FYkyhn7Ws74HGsyxDkDs9f9xug
	 XGEduXl35LXIw==
Message-ID: <sashiko-outbox-256175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 10/10] ice: fix unsigned stat widths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261207102028.1027184-11-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
 <20261207102028.1027184-11-poros@redhat.com>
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
Date: Tue, 08 Dec 2026 10:22:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ice: unlocked u64 stat widening risks 32-bit tearing in ice_vsi
--

commit ee867f9ea5517ab18dfbc5cec33bb546230584b0
Author: Petr Oros <poros@redhat.com>

ice: fix unsigned stat widths

This commit widens tx_restart, tx_busy, rx_buf_failed, and rx_page_failed in
struct ice_vsi from u32 to u64 to prevent truncation of 64-bit per-ring
counter sums.

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/=
intel/ice/ice.h
> index 432da05c48c08..a14e290ef27af 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -345,10 +345,10 @@ struct ice_vsi {
>  	u64 tx_linearize;
>  	DECLARE_BITMAP(state, ICE_VSI_STATE_NBITS);
>  	unsigned int current_netdev_flags;
> -	u32 tx_restart;
> -	u32 tx_busy;
> -	u32 rx_buf_failed;
> -	u32 rx_page_failed;
> +	u64 tx_restart;
> +	u64 tx_busy;
> +	u64 rx_buf_failed;
> +	u64 rx_page_failed;
>  	u16 num_q_vectors;
>  	/* tell if only dynamic irq allocation is allowed */
>  	bool irq_dyn_alloc;

[Severity: Low]
Can widening tx_restart, tx_busy, rx_buf_failed, and rx_page_failed to plain
u64 introduce 64-bit load/store tearing on 32-bit architectures?

CONFIG_ICE does not depend on 64BIT.  Because ICE_VSI_STAT() computes the
field size with sizeof_field(), __ice_get_ethtool_stats() now reads these
counters with plain *(u64 *)p loads while ice_update_vsi_ring_stats() writes
them with plain stores without locking or u64_stats_sync:

CPU0                                CPU1
ice_get_stats64()                   __ice_get_ethtool_stats()
  ice_update_vsi_ring_stats()
    vsi->tx_restart =3D ...             *(u64 *)p  <-- torn 64-bit load

On 32-bit systems, a concurrent update during a 2^32 rollover tears across
the two 32-bit halves and returns a transient bogus ethtool -S value.  Using
atomic64_t or synchronizing updates and reads would prevent tearing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207102028.1027=
184-1-poros@redhat.com?part=3D10
