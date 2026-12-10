Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888371;
	b=zDiw9cqrMf3EfIcXKFDTCbYXzWpXJoHCd5ZX2pa7/R9OLi3fVtgKA7TYrc6a9cGFqnMk
	 B4WhzsQv2m2HsrSCo0xdzw130xG5truaU7gqKTvKmIhrQWMlqlxfC4ygpsFvaYyyDSV2a
	 DWiMfibbSN98oyEnNWqOsvRBO8R9/87PBohwq++63clhtrco8KFhsC+cKxe23O8P1lHQS
	 3q1Syea3ijwkf8z0veY+dLZ+gScAdbHbUcjQLuM4ipbhEVsLasku3/DfFSLKt1jv9+aiB
	 OJmibslQ2v3j5Ii/R000ZAQ2tEVWssu6ygk6L81ioCLk6d98Sx+zlXcobKFZwV2lmug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lPUabu5zGTFdxiEjEFOe54osGaaN29fURCUJMctLbVs=;
	b=3Msg2ItsXLjiHj/gPWaOSWPkmaRi397Z2aY3JKeJ4BQT3QRJTYF0Ge2z6WszGkrM2ae8
	 tmQTM02L3fUZgEQFgxc9XvsQfMNOvvkkV7IP9FRAsf9C2Qy3Z8U8n8BSxTQBSdAKzhTu3
	 aS9cd1encuzjEq3wswT18jJmjRf00+Ct81t7T+t4iQEgvOdzvZVPsdekahsD/Su3+hxdL
	 4wUhSfJ34Ej16fSktPUtqgilRhBU/DM0HpfnUsjIp0tykZlWakNm9FVI3PPG++6MCR/h/
	 DfeEw+Lusg7V5BT1w1hKL9rfCniOuSEgepIqDEBY+hyEW2kgJOEwdaBqFvbuyV5S75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ca3zWkLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43088606A325;
	Thu, 10 Dec 2026 07:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ca3zWkLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38D801F0092B;
	Thu, 10 Dec 2026 07:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888370;
	bh=lPUabu5zGTFdxiEjEFOe54osGaaN29fURCUJMctLbVs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ca3zWkLz12GReFBz/Djmwylp+dW4NphvNDSNrHBX80wwyrUnigDdky5h55IvgtH8K
	 4El4fHMY/NUqBnA/is4NhAZIb3pLgE8dJK6Me7t5Sn6sVU60fvE5Q85S+rzmPY0MOE
	 LUeWQlRCa1qaYQ3Vo0B9p/XX7m5ICuraYCFjGV+Qw9nTHkCnr+qxxxx59YkyQRPge6
	 MG7wV/x4qsTGeKxPDE+hJNuCPpjBvZ5TqLUQKgMdTvD/tZHQAuTsbni7efb6HFqNqU
	 PSuSloL+Q+5ebwLpLrBs2WwFuSOOAkrVNHuXwcTrCcPC2Wteo3ZnL983Q7CbFiGE2K
	 Yn5tYq88GnoDw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 michal.kubiak@intel.com, dtatulea@nvidia.com
Subject: Re: [PATCH net v6 4/4] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <179685541005.3148.1714060539827476595@kernel.org>
References: <20261209065904.1420738-5-bjorn@kernel.org>
 <179685541005.3148.1714060539827476595@kernel.org>
Date: Thu, 10 Dec 2026 08:39:27 +0100
Message-ID: <87a4mdwpn4.fsf@all.your.base.are.belong.to.us>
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

Another day, another broken path!=20

netdev-bot+sashiko@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] This patch makes every XSk buffer resolve
>   xdp_get_shared_info_from_buff() to one skb_shared_info per pool=E2=80=A6
>
> --
>
> xsk: Keep the shared info of zero-copy buffers in kernel memory
>
> The skb_shared_info of zero-copy XSk buffers used to live in the UMEM
> tailroom, which userspace can write. This commit moves it into a single
> sinfo embedded in the xsk_buff_pool. Every XSk buffer now carries a new
> XDP_FLAGS_SINFO_EXT flag, and for those buffers
> xdp_get_shared_info_from_buff() returns rxq->ext_sinfo.
>
>> diff --git a/include/net/xdp.h b/include/net/xdp.h
>> index 07231adfb5f82..d0269a995b16e 100644
>> --- a/include/net/xdp.h
>> +++ b/include/net/xdp.h
>
> [ ... ]
>
>> @@ -81,6 +85,12 @@ enum xdp_buff_flags {
>>  	 * XDP program is not attached.
>>  	 */
>>  	XDP_FLAGS_FRAGS_UNREADABLE	=3D BIT(2),
>> +	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
>> +	 * the frame, as userspace may write the frame. The pool builds one
>> +	 * such buffer at a time, so a consumer that uses the shared info
>> +	 * later must copy what it needs.
>> +	 */
>> +	XDP_FLAGS_SINFO_EXT		=3D BIT(3),
>>  };
>>=20=20
>>  struct xdp_buff {
>> @@ -189,6 +199,9 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char=
 *hard_start,
>>  static inline struct skb_shared_info *
>>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>>  {
>> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
>> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
>> +
>>  	return (struct skb_shared_info *)xdp_data_hard_end(xdp);
>>  }
>
> [Severity: Medium]
> Does the "one multi-buffer packet at a time" premise hold for libeth XSk
> XDP_TX? In one path a head buffer seems to keep XDP_FLAGS_HAS_FRAGS after
> its packet is done. It is then freed later, while the pool is building a
> different packet.

Thanks. There are two issues here. The old libeth handoff bug belongs in
a separate net fix. I will not address that in this series.

What 4/4 needs to address is the new write to another packet's fragment
count.

Packet A arrives on a zero-copy RX queue and the XDP program returns
XDP_TX. If libeth fails partway through handing A's buffers to TX, A's
head can keep HAS_FRAGS. By the time TX frees A, RX may already be
building packet B in the same pool:

    RX builds B: 1000-byte head, one 500-byte fragment

    TX frees A:
        if A.HAS_FRAGS:
            free(pool.rx_frag_list)  # Old bug: this can be B's list
            sinfo(A).nr_frags =3D 0    # With 4/4, this clears B's count!
            clear A.HAS_FRAGS

The fragment list was already per pool before v6, so libeth could free
the wrong list without this series.

The count is different! Before v6, the reset only touched A's own
metadata. With 4/4, B can end up with zero fragments but 500 fragment
bytes. On XDP_PASS, the skb can then report 1500 bytes with only the
1000-byte head attached.

Delete the nr_frags reset in 4/4 and keep clearing HAS_FRAGS. Readers
don't use the count once the flag is clear, and the first fragment
initializes it again. That removes the new write and lets the two fixes
land independently.

I will do a v7 where the only change is the clearing of nr_frags.


Bj=C3=B6rn

