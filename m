Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320773;
	b=x0NUKG/AETH7WRixYpf7oKPh4JwsAVX21eDCFCYDP1lx4TM93GwZcDkrmK2HvK2OK96e
	 +b4+rVmgjv7YlD7ARPsoY3M4L0poNK6DYkBSfwO28Rm+4cZSNMHA+D+EQcCVODrSGv4sD
	 csgnOkHcVSldOQZJvlRh1gSDDHkkIQYLXs32U/bw4e26tQmkwjournFR8magwz8vtvuko
	 Gv3VwR+8WX7SUdv4ND5b1ZEPTgRcqfqz2ELzpmfGgvjYimEwMT0564UlR2OHnLTEY9wJx
	 gGrDMapXpjP9kSgbxb239+vFqRl+J7rssL+pRGuw6DucGbr8if1rkK4mEhzRGQpce9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pcSFS0NwUrC3Cgu2lMUtykWDU0bY8uONQXiO9W4KA08=;
	b=fmChMcngiUYzBh3Z5eLcF2R4dmylDViPVr0Z/zQo4ioxMYxlBoVJvqCVxgMNLthLAs+U
	 UGofn5asIzf/LpuyL2EVBeLeTv9VDIwVMWt1Wcc7CbkgHO2WnLieLsrDfp0DA95zq2iYm
	 IyRoLwOG1xai8A7BFLWZW4dEIe8+zsBNZSNT+2L0U/h5etpBTZvFFxiTlZ8FxH4+buaLi
	 1gaNHH6KvOhEjdoY/jlExq2ZGJcUcivfdoVYPYSKWqrnAr+u56/3t546ky/myl+hF9057
	 LxXrPPbXqUFwjGbhS9+PgKVcUAuW46tINpnpXckl4BW9GqpUREKzgZMVM3YHlVgPzSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJy9Xvqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C27606A681;
	Thu,  3 Dec 2026 17:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJy9Xvqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017EC1F00898;
	Thu,  3 Dec 2026 17:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796320772;
	bh=pcSFS0NwUrC3Cgu2lMUtykWDU0bY8uONQXiO9W4KA08=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=dJy9XvqhS3MIrw6+Pv00eTBEaS7KH8qC0uMVESX2/KmBAM98WZ0rG2Bkj6tDDiIJ9
	 ZOvYFoigZdAmnnAP1w9CS4khAdEpfRqQkBASb0QhA2tRG/8Un0q9yhAsshbQ2DqKb2
	 JtoLs89tpqoYSiiUQihi/BGoWywIyNyzHm+flkSujapXi2WMh+Q8l3QxwlorF/xUnq
	 K4Z4q89V8pD3wsSQwXb7ri+ELTmVPvNw7RHlUtEfw6yTU76AD3NiNO+3sDSDURKpXt
	 3WO7gF2x4AkTvcZi//MWacKy3/niaXah6StQc3pYfyjSXIlJwEXeuSyyjO1+X0A0Jv
	 xU82n4gIx4oLQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Alexander Duyck <alexanderduyck@meta.com>
Cc: Alexander Duyck <alexanderduyck@fb.com>, Jakub Kicinski
 <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@meta.com, Stanislav Fomichev
 <sdf@fomichev.me>, Simon Horman <horms@kernel.org>, Dimitri Daskalakis
 <dimitri.daskalakis1@gmail.com>, Bobby Eshleman <bobbyeshleman@meta.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, "Mike Marciniszyn (Meta)"
 <mike.marciniszyn@gmail.com>, Mohsin Bashir <hmohsin@meta.com>, Breno
 Leitao <leitao@debian.org>
Subject: Re: [PATCH net-next] eth: fbnic: Support XDP redirect
In-Reply-To: <CAOqJK25whvfAP-UGjcJwsMkcaVmq_e0sdo=8YLuRU=T7+WWzDg@mail.gmail.com>
References: <20261127055334.3156389-1-bjorn@kernel.org>
 <CAOqJK25whvfAP-UGjcJwsMkcaVmq_e0sdo=8YLuRU=T7+WWzDg@mail.gmail.com>
Date: Thu, 03 Dec 2026 18:59:28 +0100
Message-ID: <87qzfy1bzz.fsf@all.your.base.are.belong.to.us>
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

Alexander Duyck <alexanderduyck@meta.com> writes:

> On Thu, Nov 26, 2026 at 9:53=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kern=
el.org> wrote:
>
> ...
>
>> diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h b/drivers/net/=
ethernet/meta/fbnic/fbnic_txrx.h
>> index 6ee3cce3d942..7bc0c25ac50b 100644
>> --- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
>> +++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
>> @@ -173,6 +173,7 @@ struct fbnic_napi_vector {
>>         u16 v_idx;
>>         u8 txt_count;
>>         u8 rxt_count;
>> +       bool xdp_flush;         /* An XDP redirect awaits xdp_do_flush()=
 */
>
> Please make this a u8 rather than a bool. The other members of this
> struct are fixed width, and coding-style.rst asks that structures laid
> out for size avoid bool.
>
> The rest looks good to me. The xdp_buff already holds the page_pool
> references for the header and each frag, so a successful redirect
> hands them to the target, and a failed one is dropped through the
> fbnic_put_pkt_buff function as XDP_DROP is. The flush at the end of
> the fbnic_clean_rcq function runs on every pass, so nothing stays
> queued past the poll.
>
> With the u8 change:
> Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>

Thank you, Alex! And thanks for taking a look.

pw-bot: cr


Bj=C3=B6rn
