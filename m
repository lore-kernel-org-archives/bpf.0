Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300133;
	b=DTslIToOE5MWOnSyrIpBKxSDJp1mom2oQjfFhpki+aYrZ6KTpGOZNH+oCcavfus80z7j
	 KubdQiOUil2aByGf0wv5lMt7gjuLM7XtbxVo9ES5SQ2N4SiKkySAMDyN8XOW4H4dn3vvv
	 wfwgatbohaUw9gGJqjU1wljg++lqzniaoA0RGuwAGfM0b3Rb32eUKcJbPaBnIFKUNGIi5
	 hPwllQp+/X5+0U9yx0vD6f8JvqP+VJC9ogDwlkuvlxlSHMIfz92OLWhBltqyPcfjZGRyF
	 0CCxB1h6Ho8QuCH5tDn1kN4t9awT7mDkQcLc/1GnzjPVHsimSTF0pAfTD3wI3dTgGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
	b=hgxAU134upK0Fb1COBamSzzdj0Sgc7puAxHbg+YhmLxB14TkQlqfHVO57S6fGgJ7R5WX
	 aaJACEZSFXkTSXXR0Obbnbjfq3m4Kw6Ar2krwiZBDVxlV66471TP2RPw+b3nEybLGVDII
	 mZBGH3wyy30MVRiPfwW91e5C8AO8rLA/zYoGsE8gWLQ4vsHYLbfdh0nYqyw3ux8vM67+e
	 +4GGjQUIZdgsDA5QBX55jkiZPaHPFGqAR1sBuNYYI58E8NpnxOSEITRLEYNJ5gjWnxpz4
	 I4AP432JHx/VCYxYvvoAkAHTx+2PJcVZRz8OgGTIdVEBmc4iOcSNszl3/2i7inJmm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ou7HqjI3;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F60B606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 02:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F60B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ou7HqjI3
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so62491685a.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 18:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797300132; x=1797904932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
        b=Ou7HqjI3q2z7ptDuOCp3YPUUTDB4pxsGuZh/X+wtUlra82dZKZ3hAbZQQZfbzJV9Zm
         qQGN8ClkPdjRcr3NWibGbbkpaDe7x4cdBUR07bopKI2hSzIUWWmZsBLpDAoWNvMJKfbn
         MD3TdtE8iWBsqtj90Lv+8bsf/ENbzADScsL+VCtFHc73WnSbm8CVLzBKhTlDHqugEUHy
         uFeMAJe+KuX/5mPzotZwxWrtFZeeG0vljtiVc0mI0uUbL4sF5+bTgS79JKUugJQvqxNf
         PCHWN7DxLFB57yo7GAeRyTP6mH8LPmH+Nj28Ztq+CHN8fMF2e2pA+Bhr+bX1M6K82pme
         Xvow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300132; x=1797904932;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXQsVijDuggXxRj03B4bUHzP/nIdwF+wfrxUHuenEUU=;
        b=irvkt4R/JHyY08rzsUEgDpuldKwi9GMTLrJDgIDLfcdmDBwumWnpGLy2f4u/U1zEwz
         TkVAw2tzvLmS9WzXLEsBt1r2Kf5goJ3nZY2Q4s+3HV3hTALUHT2c74F44F8sTmIZOYwF
         eiXW/xakdW+SCw/vo7wrOuwf+/cI3EX4JNZs6k1RsdtKWOjClg79PK4RlE/FyUGfq4p4
         uNOJlc2L90NNtR09sXqouiDoiq7jKFwoKB7E9h4VEX0FdZd2bL8KIiYLSXNkRdVMSBGb
         fGEzafQkBRcLRUpiQkn9+xV1jVHagIPJx5Yg9+K9K2QWJ3PH1BdZxxCDXMcRg6G3Lqbr
         J6OQ==
X-Forwarded-Encrypted: i=1; AL+hErE7KB5KgzNvquHk8y7T/cVBwyluPCOx089NC7blQxpvDVGqrqMCXyQ0ArBd7gtFxo3b598=@vger.kernel.org
X-Gm-Message-State: APuU4Z8V+zARFAOvIasFqp0CZzx2DT3x+4cBzndYe5zcCYaD2FhZv183
	JkNwM01emZJWCg4CK/wgC8fu9LNqu5aac66eAqn2fQw7Iw9SodO/vnFl0C/LIcg61VrZZl5Kh/d
	GX6B7QXeqtQ==
X-Received: from qkgf23.prod.google.com ([2002:ae9:ea17:0:b0:94a:521e:4a3a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a292:20b0:94b:880:1cb3
 with SMTP id af79cd13be357-94b08802423mr1115162385a.46.1797300131703; Mon, 14
 Dec 2026 18:02:11 -0800 (PST)
Date: Mon, 14 Dec 2026 21:02:10 -0500
In-Reply-To: <179683635216.3148.3502435503695202801@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
Message-ID: <willemb.2173878dbfddf@google.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, bestswngs@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The patch moves only the lsm/sk_clone_security call site.
>=20
> --
>=20
> net: move security_sk_clone() out of sock_copy()
>=20
> This patch takes the security_sk_clone() call out of sock_copy(). The
> call now happens once the new socket is initialized, in
> inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). The
> goal is to stop a BPF LSM program from creating sk storage on a
> half-initialized clone, because sk_clone() later orphans that storage.
>=20
> > diff --git a/net/core/sock.c b/net/core/sock.c
> > index 5ed63d2d8976f..71096e2700317 100644
> > --- a/net/core/sock.c
> > +++ b/net/core/sock.c
> > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const str=
uct sock *osk)
> > =20
> >  #ifdef CONFIG_SECURITY_NETWORK
> >  	nsk->sk_security =3D sptr;
> > -	security_sk_clone(osk, nsk);
> >  #endif
> >  }
>=20
> [Severity: High]
> This moves the sk_clone_security hook. Can the same use-after-free still
> be reached through lsm/sk_alloc_security on the clone path?

Please respond to or address the sashiko finding.
