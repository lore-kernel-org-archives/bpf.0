Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740638;
	b=5M0XAv07LHfPOTHzG9nJqsX19hVgwBBIGv2aP24MpPyjfH9hn5W9DyksMFxuqtgiemKy
	 q9M+C69n8sHTLKxaA8JLCwJXn3AOTERc1nP/K0zkxKuq64Sx49sDOFXZV11pcgkbavuwm
	 eHwstsekQ5etSP3S0wF6JAbyZCZzBcadEA69gqDKttgaiRD7rb+Dzj5j+NAhfeJyW8dRS
	 D/GdT3g38joEhjFm/LWTLoHnKuxINvYpYAhuL9UN9qbNMUtOVFN2PgYZ14wTUrhdXgtA9
	 l7itHp71ZpEFUv7eGz1dq31wLLzDyJRo5diYRNVCK9Xe1uGnr/PVMc+ywd23RevbrBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iMcEJxVV27u25t4jJnC7StpjoflIgYxKJGuR34PN3oQ=;
	b=mePW1FhQBSfpAxNSR+OO67u3Y5QauLV6rj+QkIePJruXnFVCPVspuCIfLo1rMKunXLco
	 bDcxJh3KKN5qGL7vXwNV+lg3WTA/ohi32PHokU2sMdR08JBllvjWqtjxPOsEfJskEX86i
	 mQxBycG8ZJjSDvlMcR1tsqYV635UgVin+EFCHr7Iawk/jiTFzX8eHhb+CEJiSz7dmDotc
	 Z0xZ1ZSCSEpIQFDqqFT8LFMOtYYJQuc2Q9p7RRB1Rn+a5Xnod6KGMWJ4B6nKxLRYukvbq
	 MZdz4Xn13dkr4rjW3iuwIgUkAQNw/JrhjZZIkXjAkmERSFORsovm7zK5svHIn1VkrmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ze9Fk5Et;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183A2606A32F;
	Tue,  8 Dec 2026 14:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ze9Fk5Et
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090EB1F00A04;
	Tue,  8 Dec 2026 14:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740637;
	bh=iMcEJxVV27u25t4jJnC7StpjoflIgYxKJGuR34PN3oQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Ze9Fk5EtEuGUi1EflZPGdOXs4Rqju1cFWDozzcDwNwsv69xmhIW2GLtxBM1lzUnv9
	 eWY2bD70fssNTBQ2DAeIwUtmKEi3o33A3IFIYhPU/Av+QAibfiHDk2l3emIyWiipeF
	 mdejJ5X+RX60N7XHg2XHpdEF/blxELX4W1diHNcOkNzdwBJsiZMg8xs7q+VRui7twa
	 f3rg+gQzKPm1B6k51Pe9GeQJErWMn47hKHpIkep+lERZw6Lwf8ejUlF+IMtFAc8EV3
	 3FAlOh5Tggc6VY/YgqWvNxKk8uNTgMP+jTav80po3WmhDxsymCvmkCL1YIq2tX3KhM
	 HVOP24wOq3eXg==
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
In-Reply-To: <c40201ad-406b-45f6-9177-20fdc3a66f70@nvidia.com>
References: <20261207103558.3530745-1-bjorn@kernel.org>
 <20261207103558.3530745-5-bjorn@kernel.org>
 <c40201ad-406b-45f6-9177-20fdc3a66f70@nvidia.com>
Date: Tue, 08 Dec 2026 15:37:14 +0100
Message-ID: <877bhjx2hx.fsf@all.your.base.are.belong.to.us>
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

> On 07.12.26 11:35, Bj=C3=B6rn T=C3=B6pel wrote:
>> diff --git a/include/net/xdp.h b/include/net/xdp.h
>> index 07231adfb5f8..052402766988 100644
>> --- a/include/net/xdp.h
>> +++ b/include/net/xdp.h
>> @@ -178,17 +189,26 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned ch=
ar *hard_start,
>>=20=20
>>  /* Reserve memory area at end-of data area.
>>   *
>> - * This macro reserves tailroom in the XDP buffer by limiting the
>> - * XDP/BPF data access to data_hard_end.  Notice same area (and size)
>> - * is used for XDP_PASS, when constructing the SKB via build_skb().
>> + * This reserves tailroom in the XDP buffer by limiting the XDP/BPF data
>> + * access to data_hard_end.  Notice same area (and size) is used for
>> + * XDP_PASS, when constructing the SKB via build_skb(). Buffers with
>> + * %XDP_FLAGS_SINFO_EXT keep the shared info elsewhere and reserve none.
>>   */
>> -#define xdp_data_hard_end(xdp)				\
>> -	((xdp)->data_hard_start + (xdp)->frame_sz -	\
>> -	 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
>> +static __always_inline void *xdp_data_hard_end(const struct xdp_buff *x=
dp)
>> +{
>> +	u32 tailroom =3D SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
>> +
>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>> +		tailroom =3D 0;
>> +	return xdp->data_hard_start + xdp->frame_sz - tailroom;
>> +}
>>=20=20
>>  static inline struct skb_shared_info *
>>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>>  {
>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
> Future improvement suggestion for CONFIG_DEBUG_NET: track the xdp_buf
> owner in __xdp_buff_add_frag() and check it here against xdp. To catch
> places that assume that sinfo is not shared. Does it make sense?

It does, and sounds useful -- the pool builds one packet at a time, so a
check like that would catch a user that keeps the shared info of an
older buffer, right? I'll look at it for net-next.

[...]

>> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
>> index 5ec092f7cb6f..28bdc63551bf 100644
>> --- a/net/xdp/xsk_buff_pool.c
>> +++ b/net/xdp/xsk_buff_pool.c
>> @@ -229,12 +237,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>>  		segs =3D 1;
>>  	}
>>=20=20
>> -	/* open-code xsk_pool_get_rx_frame_size() as pool->dev is not
>> -	 * set yet at this point; we are before getting down to driver
>> -	 */
>> -	frame_size =3D __xsk_pool_get_rx_frame_size(pool) -
>> -		     xsk_pool_get_tailroom(mbuf);
>> -	frame_size =3D ALIGN_DOWN(frame_size, 128);
>> +	frame_size =3D xsk_pool_get_rx_frame_size(pool);
>>=20=20
> I like the cleanup. But is this appropriate for a fix?

Hmm! I can respin with only the move of the shared info, and keep the
tailroom of multi-buffer pools and the headroom limit as they are.
Giving the device the whole chunk, and this cleanup, would then go to
net-next once the fix is in.

Would you prefer that, or is it fine as is?

> Either way:
> Acked-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks!

Bj=C3=B6rn

