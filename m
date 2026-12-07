Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639051;
	b=F39/HCrEDsVGnalgyBkLofbKmFG0LHvAt8vUGKT/f74gKp3CRzzPwUF94rsk13omVHID
	 DXWuI8VAyZchV1M9VAjnwxouf2naIb23zX9ZBMxj/w+4GHAdRCXNYdKfK3rw3SlQeAaGw
	 PwOTBy/hqk5IrAQADct3FBS/J8FlGS2XWjySarNgU6pdG3Z9WXAn+x09W8noP54jLAr3D
	 1wecYDMDB+ZzJlzlOLP9QTNTmvcbRnL9vP21t2KUFqQ/z2+RbHRCUSO8CjA4SuATj6N2u
	 UKmqU3KPxMupsrFwjqg8HXhRRTuYLWhKIgeG2szF30kzHmp1Wc/3GkM6wSIpJLDdc/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g+Pb/3QpU1Qz1mjBVqNYPQWw+4QVog2uErACnSvTabo=;
	b=CISkNxEawLuQXwM4tE1mgB2NFio59EXzMr3KWIOjnga2t409MI+phMur8uxldSOn34bg
	 r0VC9wjJDW4dZwGZ7/pKDh4gM0Q5Pj09Rg0tECAlguq9LhMk3Wr9noh20V3B7yF402dZB
	 yESB22RX2bHfnZ8AgwMwt4QBVQEbDiRUwJfKcyj2nePs8jfMxC6AWN41cXP9Kl7JeOCnF
	 7M3n0K4EG1umLSLZ5JWxRCyDo9BXIU/8eRwizAkSWtSrrAuukMW4+cEnH9eBJglLW7KuI
	 H4F/my3MHP7qrcMQNTUZEtAUQGzcFuBS98oTaHiEWIe4VUHIjzEHkvlDQh2WPyTtBXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwvSUGwV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F2B606A31F;
	Mon,  7 Dec 2026 10:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwvSUGwV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3C9C1F0093B;
	Mon,  7 Dec 2026 10:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639051;
	bh=g+Pb/3QpU1Qz1mjBVqNYPQWw+4QVog2uErACnSvTabo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=nwvSUGwV4bqF8JTa+gQVluLx7VwD+NtRhEBM/6x97AkulEKGohG4v0bEmMA/xTc48
	 1VNnL1aYQh6MADsiyZ4TsoRcYbogVP0JsxmJU3IYyiGGGzCEQ1t1E9cOPRkksEqTjP
	 SNA97JLHXin+/WKxJUpphggAgtj2l+elvmPZWUxrjy0cOel2q4AtNcmP8+Q3HDcK+1
	 h2x+tQZAoHb4K1ffYH9xpCS3908rNEFfjs+1wAZJytLd5vjys3PRHWFasRuMI91DO6
	 fwj/y4RXEpgKuZRj1rnSCYYzN3jAriBWBAJX3iXYaPkbZuHw55Qh5jzar1ELPHZ/TW
	 HEGfR8/M/zlpg==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net v4 5/5] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <sashiko-outbox-251624@kernel.org>
References: <20261204142030.626820-1-bjorn@kernel.org>
 <20261204142030.626820-6-bjorn@kernel.org>
 <sashiko-outbox-251624@kernel.org>
Date: Mon, 07 Dec 2026 11:24:08 +0100
Message-ID: <87cxrdz8vr.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] xsk: order-1 kmalloc demotion on 4K multi-buffer XDP_PASS skb
>   heads
> --
>
> commit 97c565848cf50ed7cfbc3a8831daad9dd6b074f8
> Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>
> xsk: Keep the shared info of zero-copy buffers in kernel memory
>
> This commit moves the skb_shared_info of zero-copy XSK buffers from UMEM
> tailroom into struct xsk_buff_pool and drops the tailroom reservation
> from zero-copy multi-buffer Rx frame sizes.
>
>> diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
>> index a40ad3f90f13c..ec74bf3ffa510 100644
>> --- a/include/net/xdp_sock_drv.h
>> +++ b/include/net/xdp_sock_drv.h
>
> [ ... ]
>
>> @@ -58,18 +53,7 @@ static inline u32 __xsk_pool_get_rx_frame_size(struct=
 xsk_buff_pool *pool)
>>=20=20
>>  static inline u32 xsk_pool_get_rx_frame_size(struct xsk_buff_pool *pool)
>>  {
>> -	u32 frame_size =3D  __xsk_pool_get_rx_frame_size(pool);
>> -	struct xdp_umem *umem =3D pool->umem;
>> -	bool mbuf;
>> -
>> -	/* Reserve tailroom only for zero-copy pools that opted into
>> -	 * multi-buffer. The reserved area is used for skb_shared_info,
>> -	 * matching the XDP core's xdp_data_hard_end() layout.
>> -	 */
>> -	mbuf =3D pool->dev && (umem->flags & XDP_UMEM_SG_FLAG);
>> -	frame_size -=3D xsk_pool_get_tailroom(mbuf);
>> -
>> -	return ALIGN_DOWN(frame_size, 128);
>> +	return ALIGN_DOWN(__xsk_pool_get_rx_frame_size(pool), 128);
>>  }
>
> [Severity: Medium]
> Does removing the tailroom subtraction demote 4 KiB-chunk multi-buffer
> XDP_PASS skb heads to order-1 kmalloc-8k allocations?
>
> With a 4096-byte UMEM chunk and zero headroom, xsk_pool_get_rx_frame_size=
()
> now returns 3840 bytes instead of 3456.  On idpf (libeth_xskfq_create()),
> a multi-buffer XDP_PASS head passes 256 + 3840 =3D 4096 bytes to
> xdp_build_skb_from_zc() -> xdp_zc_alloc_head().
>
> Because SKB_HEAD_ALIGN(4096) is 4416 > PAGE_SIZE (previously 4032),
> xdp_zc_alloc_head() bypasses system_page_pool and falls back to
> __netdev_alloc_skb() -> kmalloc-8k.  i40e_construct_skb_zc() hits the same
> order-1 fallback in napi_alloc_skb() once totalsize reaches 3840.
>
> This doubles skb head memory and truesize from 4 KiB to 8 KiB on every
> multi-buffer XDP_PASS packet, loses per-CPU page recycling, and risks
> GFP_ATOMIC order-1 allocation failures under memory fragmentation.

Yes, and that's on purpose. Single-buffer pools already work like this.
Keeping the tailroom costs 384 bytes of receive space in every buffer of
a multi-buffer pool, and with 2K chunks a 1514 byte frame then needs two
buffers instead of one. XDP_PASS is a slow path, and few AF_XDP users
pass large frames to the stack, so I'd rather keep the receive space.


Bj=C3=B6rn
