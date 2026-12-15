Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352955;
	b=kLtwzGhAYE1Tttge1bKMBFwEaqCYpuKk0Q0PD2+w/P08CpjRc9RT88drDrt3KxxW4h7z
	 L5BAj7WNg0dfcCn6brVY2/HT6iPG8ZSPkeWi+swNRpyjvkI+GkYdTHyKGk9xUSQqzCz6/
	 Y9ZtYtyivi32YQr3f+NunSBpD3YTqielu0T5SHk5KuhTqWkN1Oe3cW+b7GwxLo8J/HwOW
	 1OFmBEjgBwJpfElTy8xcZSmWPt00LjK9RvIyD02tDvJaM/f+PXbRdzr/QinPeveQVTi+o
	 2bDtQbUD4v96s+BfnNJZnZ3I5hyQetRI3uYEtHNNaffL2tF4QsSJWEGU9p43CH/5L+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZIVAV22+GUWwPgo8SxsT8rI75yssL+Z2PJu3O1RiWak=;
	b=XpqSWZ2B/XlwkvzgeOzfNAaBwXYdCZp2K5G9Ft5i88S7myIft/KzC2IoaJmfh95BGZgy
	 9KlaffXT72uIDqNOOSERXc1+r/ih7oCwsEPRnDZa+ijl52M2/bqSOum+UcurgF84X9VRj
	 +BLz1HoObqyALToGUjygAvJAEbe2nll6cKljpw5itdEEGnSog1z8mYS/Tq5KtTe27Buzp
	 UO0e2+Kwvma99xDnWkc1EX559M5G1mdQ//+LRuNwpbLw6x+79G5JBzfwU7gXl1SWGfmH8
	 oIdRkjiHuE/QLILIj+I+KhqwTGzALmz0XXn1AcY/F7E26esoyKx7UpcO3W0KLB3JRsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/HFdmQ3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7653B606A322
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/HFdmQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FD0C1F01564;
	Tue, 15 Dec 2026 16:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352955;
	bh=ZIVAV22+GUWwPgo8SxsT8rI75yssL+Z2PJu3O1RiWak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n/HFdmQ3ojaYiWXIfoTV5yRQ1TzoT61RV/pFJ7CmSKent1N/gG/dyygyPDCJKH0R/
	 2AiyfxM6DZvLQFRyKvzSXx2ogJuJO++mDjWwcfHGWVuwTyGlrEupsi9isKsYA2LEO+
	 JYCM/CWHsMBq6tRzjSmSTas8qc473unwifo6EXRe76AJMZxziQXuN7e/KN359BxAOd
	 ZwXjIpAUMrsgYTJK8c6SQHThnkVx67UuxJKP3G/VWeQKYEI61sWVqawq7WyeOMdizU
	 SP1DVDq57/xFuzPHn+AA+G5KlGnhjSYGWke8Kgk5wWtqPoiYPn3f2bMNFfj6E9tqBx
	 Xpi7d+Np91qxg==
Message-ID: <sashiko-outbox-271092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v10 4/4] veth: implement Byte Queue Limits
 (BQL) for latency reduction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Simon Schippers" <simon.schippers@tu-dortmund.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261214164113.34508-5-simon.schippers@tu-dortmund.de>
References: <20261214164113.34508-1-simon.schippers@tu-dortmund.de>
 <20261214164113.34508-5-simon.schippers@tu-dortmund.de>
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
Date: Tue, 15 Dec 2026 16:42:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] veth: byte_queue_limits sysfs and BQL APIs overloaded with
  packet counts
--

commit 57c4b9ad7a9998d66782469ee6c8c769717ee874
Author: Simon Schippers <simon.schippers@tu-dortmund.de>

veth: implement Byte Queue Limits (BQL) for latency reduction

This commit enables Byte Queue Limits on veth devices with a 100 us
completion coalescing window, charging one unit per packet in
veth_xdp_rx() and completing them in veth_xdp_rcv() and
veth_napi_del_range().

> diff --git a/Documentation/ABI/testing/sysfs-class-net-queues b/Documenta=
tion/ABI/testing/sysfs-class-net-queues
> index de0732fd9102f..e72f77baa731c 100644
> --- a/Documentation/ABI/testing/sysfs-class-net-queues
> +++ b/Documentation/ABI/testing/sysfs-class-net-queues
> @@ -79,7 +79,9 @@ Description:
>  		on this network device transmit queue. This value is clamped
>  		to be within the bounds defined by limit_max and limit_min.
>  		Read-only if the driver supports completion coalescing, see
> -		coal_usecs.
> +		coal_usecs. veth counts packets instead of bytes, here and in
> +		inflight, limit_max and limit_min, as it takes about the same
> +		time per packet regardless of its size.

[Severity: Medium]
As reported by David Laight on v8 [1], should byte_queue_limits expose
packet counts on veth without any machine-readable unit indicator?

Every other BQL driver accounts bytes in netdev_tx_sent_queue() and under
byte_queue_limits/.  Generic userspace tools writing byte-scale limit_min
or limit_max values will silently set packet limits above VETH_RING_SIZE
(256), disabling BQL regulation unless they special-case veth.

Monitoring tools will likewise report packet counts as bytes, and the
separate inflight, limit_max, and limit_min ABI entries still state bytes.
In the kernel, try_bulk_dequeue_skb() subtracts skb->len in bytes from
packet-unit dql_avail(), mixing units and suppressing qdisc bulk dequeue.

[1] https://lore.kernel.org/r/20261209110320.09c32dce@pumpkin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214164113.3450=
8-1-simon.schippers@tu-dortmund.de?part=3D4
