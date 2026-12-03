Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277692;
	b=KdEgxK/vuMbCNBZi8clbbw/pry8zTN4vF3sVnKAZptwHIf1jStqXebUDCE4uyHX6zK1K
	 lOQeBF/yziEGsaStRrxyqOGkf+ztk1TJ8x3xHVq/H/uZGCW48MLXUpkhetD25Yrs3t0iN
	 fscf1N3vHGky6v7P8NTdvLjUEZVHdnZ36vmebsOY/pbwG8EyP2eXrwN+M4KSeIa9FP2MJ
	 XWPY4THXu5Ly2+5QKViExcTHMKa06O0boZHIp34K1TfdBgfsZN8udxW4e5bf4ZrvtkSfP
	 wxX6p1kL4YKlIsnZ3RH5tTq75+KvE9f2HfyWZ6lupl1YbN1QgxiJwM8VbV+jcXx8DwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277692;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=p2anrbYOgdeMsN4bRsNrxWmsy/HrVS4CS48Ok5lwSNc=;
	b=4nEVxipPZpWeQCDmHQ7Lgs3HVlcHAlTCWcBALcbuhD9bDgk6i4Ovgls/KDtQJsEW+pfu
	 WcaIlu6rzcRjslklCd7GufjVUl1/SOTusRl8Ses/ehJHM0DMwMKeOotdseQp88lJrtQ4j
	 n9+ZOhDH+7fXBW5xLZH0jZPgHPAF1edwnjarQ3HtOE4FK8R8nucTXCqS81ZM1bb2iZ1iX
	 DPeopx+rM4AOeANTnUw4DqFMh/CKWpR9gB/1O56kZN/a3gObMS5hPgMXAncRW9JKgN4Wf
	 qXux588wtahcnho+wywJvq116VV4K0hz+fRIfAS3OfBcRZ5KntMkesrE0euYOl6GgFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=byUaY+fF;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21890606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 06:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21890606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=byUaY+fF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796277688; x=1796536888;
	bh=p2anrbYOgdeMsN4bRsNrxWmsy/HrVS4CS48Ok5lwSNc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=byUaY+fFRYB/v55ZHLucURKqRr/dMRWGiCbbBSqdXLfdKCB12eYb/pd5tke2FEE5B
	 P9a1Y8ntqlcTuSQWl4bhXoutKrID8xETCJox9AYN3gjyjOq0/YdThaQvqhYtQDiII3
	 cqrrfks6pPqsxMti4Q1illdwnd+m7m7ajBHV1q72SaGfWqOltRP8NOOqkCExUnufsj
	 G8Hjli75PaYg/QwpACFpxju2NFKTsv2QZcLbBe+6UEchbbbxzzozJGlKQBU7FQ0IO2
	 cHCO8jGHbkmfjX+9MyYAekS93LCnY9Fv0VzioczTXnrFybZsbnpnE+2e6lDNjERKHE
	 QnlShPQuAt6vA==
Date: Thu, 03 Dec 2026 06:01:24 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, "jiayuan.chen@linux.dev" <jiayuan.chen@linux.dev>
From: Paul Moses <p@1g4.org>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, daniel@iogearbox.net, martin.lau@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me
Subject: Re: [PATCH bpf] bpf: Check and set TCP congestion control from the same name
Message-ID: <qVyjBs4fA87qgSvGbo9KspoEi9kwKcz8aWAk0pGKhtcga_57xW_R4fOeieK1HnoWP5TmgZbXBUXzXzk9jFtMvkvoBjLLsuJpnrfIQII52KU=@1g4.org>
In-Reply-To: <DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com>
References: <20261130065659.621451-1-p@1g4.org> <DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: b61a4bc7b520b53467bc7c022f6ae8325a6bbbd3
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

On Wednesday, December 2nd, 2026 at 9:59 PM, Alexei Starovoitov <alexei.sta=
rovoitov@gmail.com> wrote:

> On Sun, Nov 29, 2026 at 10:57 PM Paul Moses <p@1g4.org> wrote:
> > BUG: KASAN: invalid-free in tcp_cdg_release+0x38/0xac
>=20
> A route with "congctl cdg" gives the same splat without a race.
> tcp_ca_dst_init() replaces icsk_ca_ops and keeps the state of the old cc:
>=20
> =09=09bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
> =09=09icsk->icsk_ca_dst_locked =3D tcp_ca_dst_locked(dst);
> =09=09WRITE_ONCE(icsk->icsk_ca_ops, ca);
>=20
> icsk_ca_priv[2] is ca->gradients in cdg.
> With TCP_FASTOPEN_CONNECT and TCP_FASTOPEN_NO_COOKIE:
>=20
>   connect()              TCP_SYN_SENT, tcp_connect() is deferred
>   setsockopt("bpf_cc")   ->init() sets icsk_ca_priv[2] =3D X
>                          icsk_ca_initialized =3D 1
>   write()                tcp_ca_dst_init() sets icsk_ca_ops =3D cdg
>   SYN-ACK                tcp_init_transfer() skips tcp_cdg_init()
>   close()                tcp_cdg_release() does kfree(X)
>=20
> tcp_ca_openreq_child() doesn't clear icsk_ca_priv either.
> bpf_cc->set_state() can write it in tcp_disconnect() before listen().
> The child gets a copy and tcp_cdg_init() doesn't reset ca->tail.
> With tail =3D=3D 255 tcp_cdg_grad() writes past the end of ca->gradients.
>=20
> Both should reset icsk_ca_priv and icsk_ca_initialized like
> tcp_reinit_congestion_control() does.
>=20
> pw-bot: cr
>=20

Oh wow, thanks.=20

tcp_ca_openreq_child fix looks dependent on this, should it be one series o=
r count on
it being merged by the time I finish and describe dependency in cover?

https://lore.kernel.org/bpf/20261130041156.295524-1-jiayuan.chen@linux.dev/

