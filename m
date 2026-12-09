Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799104;
	b=CE5DQQ3VrsbTmxPZ5YMyFI0fbgNCv09Or/5Q0Dm7DavQMJkYSXthFNyB4L4HseiK0YTI
	 Pl49fryAo60ahBsSBWBN9+ZNgIHwcG9EbeNT+qA4CQqe3U3RdYkH+8EXbXQLA6YOa6k7R
	 7fJJGqsGThqipT3TGLm/FQvoBBQlcWrgvTvfHEwen4ocyprMYytFjsKMlNstRaBS6fzqd
	 r/1Ec47J7chii2cDgDEhQ99bh7D6wAr3xtOsTIAkrfXx8o72kcD5bIlBpjP5zwhZ203Vb
	 JuSd09y2xijjXaDdszQdxsQYxf+FjkHp92RPeyzPZuOqbjVOd4ShxO9MiCBvWVGW/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GZk0+N73vaE8AHqkItbJczuNa9eHlYwBDL9HLMruTIM=;
	b=IUmELboCxsMb2T/qyBAIztyQgFZchM1DDLpIGaiqdkMGlwDV3zbNmgp3eN/DLAi0c4RO
	 NZQGOxxXDuou0/kpCG4zHmJBXSSbsHc6UASg/T487s7k9PRXnimtJRAbtYpftE4JJBtg1
	 PLFwRdJdIyS+KTnzwqIbfMa/6mf0G4tx00c1n1egoH+8ZyEcVokxlfJIeiUcOvvHaoIkn
	 gRhDrdUHx9Ho6s8Jb34DFaorCIoTv2q5QbyNUIxTg5akheLfYj6lZsxDu6vcKU4jyqH6Q
	 VKWkpoOzE+nKlS3K9Xd3xgzQhpeVLU0lPSMgAVH8dNu7o4cxh8CY1b96sJ9Z+ynKl1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glaGuaJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309BA606A336;
	Wed,  9 Dec 2026 06:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glaGuaJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48AF41F0092B;
	Wed,  9 Dec 2026 06:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799104;
	bh=GZk0+N73vaE8AHqkItbJczuNa9eHlYwBDL9HLMruTIM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=glaGuaJxXR+4+CEPmUieGyXrh6PWgNc7thFQDGdptE0Ix0jpUU2kk7tnDxi1LoZYm
	 i0uFmSNu1qRUHTh8pSSGcVZuC7WY/Mg+jhc987mtf3yTha4oGjbYPP5E1XYXDpMBgl
	 Cf/iTJjRp1KnGB7mhFxUBnM0LsfDhNS/bJpBZQHJ31yYAhZ+vZreABfJ9KNvCebpEn
	 pBbkxH6g1YNm4OpXy7QKje/fGXke1j3+RuUr25FUogqFtD3lNZdzYCazk4ZsO7NaYj
	 tOEIaIQr8HhWVYW3RCpR82bam1inDtC2HxlRrVYWdhCrflikiuZP7Ub1qd2pOyOwGS
	 4vcYyLvrj3bfA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Dragos Tatulea <dtatulea@nvidia.com>, Magnus Karlsson
 <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer
 <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Andrii
 Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar
 Kartikeya Dwivedi <memxor@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, intel-wired-lan@lists.osuosl.org, =?utf-8?Q?Cl?=
 =?utf-8?Q?=C3=A9ment?=
 Lecigne <clecigne@google.com>, Michal Swiatkowski
 <michal.swiatkowski@linux.intel.com>, Sriram Yagnaraman
 <sriram.yagnaraman@ericsson.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Michal Kubiak <michal.kubiak@intel.com>
Subject: Re: [PATCH net v5 4/4] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <da1c003e-2db6-40ae-98d3-7524ed48e5a8@nvidia.com>
References: <20261207103558.3530745-1-bjorn@kernel.org>
 <20261207103558.3530745-5-bjorn@kernel.org>
 <c40201ad-406b-45f6-9177-20fdc3a66f70@nvidia.com>
 <877bhjx2hx.fsf@all.your.base.are.belong.to.us>
 <da1c003e-2db6-40ae-98d3-7524ed48e5a8@nvidia.com>
Date: Wed, 09 Dec 2026 07:51:41 +0100
Message-ID: <87h5gnx7ya.fsf@all.your.base.are.belong.to.us>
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

Dragos Tatulea <dtatulea@nvidia.com> writes:

> On 08.12.26 15:37, Bj=C3=B6rn T=C3=B6pel wrote:
>> Dragos Tatulea <dtatulea@nvidia.com> writes:
>>=20
>>> On 07.12.26 11:35, Bj=C3=B6rn T=C3=B6pel wrote:
>>>> diff --git a/include/net/xdp.h b/include/net/xdp.h
>>>> index 07231adfb5f8..052402766988 100644
>>>> --- a/include/net/xdp.h
>>>> +++ b/include/net/xdp.h
>>>> @@ -178,17 +189,26 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned =
char *hard_start,
>>>>=20=20
>>>>  /* Reserve memory area at end-of data area.
>>>>   *
>>>> - * This macro reserves tailroom in the XDP buffer by limiting the
>>>> - * XDP/BPF data access to data_hard_end.  Notice same area (and size)
>>>> - * is used for XDP_PASS, when constructing the SKB via build_skb().
>>>> + * This reserves tailroom in the XDP buffer by limiting the XDP/BPF d=
ata
>>>> + * access to data_hard_end.  Notice same area (and size) is used for
>>>> + * XDP_PASS, when constructing the SKB via build_skb(). Buffers with
>>>> + * %XDP_FLAGS_SINFO_EXT keep the shared info elsewhere and reserve no=
ne.
>>>>   */
>>>> -#define xdp_data_hard_end(xdp)				\
>>>> -	((xdp)->data_hard_start + (xdp)->frame_sz -	\
>>>> -	 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
>>>> +static __always_inline void *xdp_data_hard_end(const struct xdp_buff =
*xdp)
>>>> +{
>>>> +	u32 tailroom =3D SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
>>>> +
>>>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>>>> +		tailroom =3D 0;
>>>> +	return xdp->data_hard_start + xdp->frame_sz - tailroom;
>>>> +}
>>>>=20=20
>>>>  static inline struct skb_shared_info *
>>>>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>>>>  {
>>>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>>>> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
>>> Future improvement suggestion for CONFIG_DEBUG_NET: track the xdp_buf
>>> owner in __xdp_buff_add_frag() and check it here against xdp. To catch
>>> places that assume that sinfo is not shared. Does it make sense?
>>=20
>> It does, and sounds useful -- the pool builds one packet at a time, so a
>> check like that would catch a user that keeps the shared info of an
>> older buffer, right? I'll look at it for net-next.
>>=20
> Thanks!
>
>> [...]
>>=20
>>>> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
>>>> index 5ec092f7cb6f..28bdc63551bf 100644
>>>> --- a/net/xdp/xsk_buff_pool.c
>>>> +++ b/net/xdp/xsk_buff_pool.c
>>>> @@ -229,12 +237,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>>>>  		segs =3D 1;
>>>>  	}
>>>>=20=20
>>>> -	/* open-code xsk_pool_get_rx_frame_size() as pool->dev is not
>>>> -	 * set yet at this point; we are before getting down to driver
>>>> -	 */
>>>> -	frame_size =3D __xsk_pool_get_rx_frame_size(pool) -
>>>> -		     xsk_pool_get_tailroom(mbuf);
>>>> -	frame_size =3D ALIGN_DOWN(frame_size, 128);
>>>> +	frame_size =3D xsk_pool_get_rx_frame_size(pool);
>>>>=20=20
>>> I like the cleanup. But is this appropriate for a fix?
>>=20
>> Hmm! I can respin with only the move of the shared info, and keep the
>> tailroom of multi-buffer pools and the headroom limit as they are.
>> Giving the device the whole chunk, and this cleanup, would then go to
>> net-next once the fix is in.
>>=20
>> Would you prefer that, or is it fine as is?
> I think it is better to keep the fix small.

I'll spin a v6!

pw-bot: cr

