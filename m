Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400952;
	b=3oDnkNcJDSrt1vvo1C8/eOUSu97ozjBMbRdDGy13CSOFey0AjNjX5QkuOAf7fvXAJHdU
	 Q4vuTvqQV6t15S7d+fBYvH5nj9JLmHInW/XJx9quNEKaQoM/7xKFeznfSwCtjapwX7rQ/
	 dfV1InnH+LZ7agGUz83P5xx+1ofR+enMrYL7OLvcEO/NA2a2/Tsn+SF1PMDs1YaGAptO+
	 6pZlTPN9NlrJtEL0DX33qoxuyVqV1q5fR8IoRbP29gHBk4ySTC5R4HSkAslTCJjyc5PaV
	 Bs/+ZG0RghpzphIKfhccIzoFaV6ro+K/qv3Ma2At7nahB2C0hschXnQExyT6OCN6xbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xS20rag3NkraQa8bx76RQ3sJV2CU2CSUmyarRYZaX0I=;
	b=w95yVA3tz9MVjqbldPsqPPHCLnWmshiANBYvd5ar34wpbsXzBnMB4+AIL7t6rKJxu7x3
	 eghmOlyksB/3KGMa3QXRN2nZpQQ4gZWaIIU7uiRbgpj3JRUyMEO/hPqH/lFOlTHfzFvng
	 QYZHNc0I4vqDkb6pwgg3uRJWoaPv4xsJla4g3YoLFgFmU+gfZlmNPvNq2oujv0MI4kiXm
	 YznnvUaJGw1hCD85/oIORBMCP3oPqjF5ZFwyc73ljLkV1u2HiS6khwh3nF1tLN8btG4JZ
	 RhGmgbRRD6QEi1t1CcXl6/PkBU0VwPhdMwIpQRoud73d+lMs4CttUsvjHHaVbXkJheQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gKZOlJMP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296F4606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 06:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 296F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gKZOlJMP
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1698758c88.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 22:02:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797400951; cv=none;
        d=google.com; s=arc-20260327;
        b=MUytLgJBSUL1AaTr3AV2PjBbBqlZxPTquSj0Bw7EB2lLFUy7J10lVSF5nkw+uBSFOa
         vNfktRXH5Np+QarWqoOK7UQK+dbhY/wc0waN1mE+L+M5zwL5bkx7PunR4hSHwm/m/Fwb
         gpZ4Ciimv4YYZMNqgwHcfpX2YjIGMN0Go5CNRvUYYBiZ8sNibJ7dz9OqbQNMRh9jsDpv
         W/v5fzlTsfZDe9FccaJF/9/kNO5daLfTC41W1AvPIKIwEKuqEf7qibiFA6adTF+YfUbm
         MEMlgDoR9LwpurdFkct9fuqa/lrLTkk1o6uwZD4HGz8Kr2Gf9IUFEiqoxdbS+jKbVbmP
         Asuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xS20rag3NkraQa8bx76RQ3sJV2CU2CSUmyarRYZaX0I=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=h1do+ci+Kj06MMX/NCpAEvDPx2mh1oTa4CXcRXJZ2Nd93AVQgZBB8YFTJlmOQl53OK
         Nh6oRRSr2tVYzJ1uTZX7i5q7aRAP2EZ967foVf7Wc5foMUSLSCkOFD7qogZwGeuFtcU4
         XrU0TVKhjBAoGXNugweMzWJ9Uhhapvty3s1mLtBJw/lVkf9H/TmfhwnQynZXRs+cAPd0
         CJAl6kkb/D8KMgyou8Q6r5iMWxagT5gpTngN4SCnvkU3icbBJ55oUVmUVJyHd0wH4n45
         LqqwITvkTMYye+SOtCZS106MvYbKGivPlIfiyQtlsnDBbHs464u4PONUr2tjz4GSrrV4
         rRRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400951; x=1798005751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xS20rag3NkraQa8bx76RQ3sJV2CU2CSUmyarRYZaX0I=;
        b=gKZOlJMPYCfZ2b3uj68bTOpd5dHAPreKWthVeM5O/DdlJ+mTTVIAA23+t1I3M9guhE
         KJgnv4/N4M6nqJuVSo5qL5VU0VtJRdsgHRebbJdbc2pnFsw95a1H2uVn0lvtTdGZWSPD
         44UCUfaVIpnO79Wcx8zEytVYMH05kM44AgLwKiaDKcCqzsktocZZuwkTAFDJPmmd9Bey
         lUZHVWw3AqFuTMHoubmNNBvCyQ9Ev42pYuEG2p09bmjyq+pYh5QTGrw79b+mOfwWgBzU
         FrJPh1CElcnKFkA1bKbVSV3Ng856vr+VstipfVn7eCo/Jj4HG2HflhwsjDmxsjjwQcdy
         +skA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400951; x=1798005751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xS20rag3NkraQa8bx76RQ3sJV2CU2CSUmyarRYZaX0I=;
        b=ox8RKkK3IlqSAF4evz9GHzuYOh8EDI2WiT9EuSNZmIaHrEwyFrzugW9hASwRAanj4C
         UX7BriDXSk+SOzv17urU6zc4tKTPzSjEY+wMcrd3wOXnWYdeQZ89tK1GKIoAsJpSFUwB
         GCfSNEoZ3hODTZEGPkShPG8fOIUjScjvV6lFel7rOmBHz+XuL/OTltCq2XjjX6B1axjB
         OXv2+/mp+0NEP5AfJj63XyQmFqUcwUBoqW/gFrz9ICR4zEvq9W8UBEdaqk8gixQ4MOUL
         Nyo5xbaK9BWJ46KypnJ/BdlqbMW+7vED/xVk/3m+ff9YBBCkqlirT+OZJSGNArNSffK6
         L+wQ==
X-Gm-Message-State: AB4q+uFVsIFrxkZOry7RgtMNzEu7QOTUD0n/zD/SJEMz1oXrpmzB2gpC
	9MeG/WkSkFhXexMNCDmZnc6/7XlycgcKUMSsZVN4PeBTDM4TSRwDzOAlDxj2lZaceqe7LtXQToa
	NwlDxa9vlt2StZrq6vNakr7h7Y76gB9G3tgFYmBCsl7FnGqO+dOuz+rOR
X-Gm-Gg: AZFdTZe8GKxK+ZHKFeeIaYMfkYm1QwLejo14I5Fgzugfz4leuG71DrjQhCAgEfu00k2
	J5T5k4Z8hxbf0sppeo3i/vVSSQY6gg3tDzeaXu7QUExyjN9lQRq45RSEuAuUVzb7wHmjaWogYce
	eCwUaGOvsup2MAG64TT1tRhweybRoH5ioBGxGBdjbBLavyWVgjIvvL0AoRvwDRAoan+eP92GBbn
	X6iSkHgpWxx8ykUs8fggyP1z+g4XRsPxDspyiM8VhZl0QGLS8T7zw/P8/D7UMfsB5XVEaAiY/q0
	tT6hX3A3w0RNpY5oGTfWqPLPWh4z7AbjCPbHJiDvuF807GpfYV1+wDYn4HUy/AVG3DJgbxRgYbT
	wi+X7r9+RGIBA7kpZycdWyNC1k0oX8BAkrqNdJeLyzkXbBiqCBvynEpwkYfRVjTObPfzYM7UYCB
	mj+h5ERcUtHE8draeOweotFRZOEIrtdt1mt7zkMLpZ4ysFq/VIoaacce8RR7s6hP8t7La+pl3m+
	k9WvHp5B6hgM9sHc09+tF/3qC0j
X-Received: by 2002:a05:701a:695e:20b0:1b8:fd6c:9cf1 with SMTP id
 a92af1059eb24-1b8fd6caae2mr1089994c88.6.1797400950477; Tue, 15 Dec 2026
 22:02:30 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216054342.1697307-1-kuniyu@google.com> <20261216054342.1697307-2-kuniyu@google.com>
 <sashiko-outbox-272231@kernel.org>
In-Reply-To: <sashiko-outbox-272231@kernel.org>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 22:02:17 -0800
X-Gm-Features: Aa3M54r2Ywt-3Fo_UMB3sTN2KdYeKUP_oiOraqtNGvTDB-Poa56CGF10044R4pg
Message-ID: <CAAVpQUBO6ZTA87qoJOP4fNLUX4mZ8uEVCutPY9iZqxwP_q9atw@mail.gmail.com>
Subject: Re: [PATCH v1 bpf 1/3] bpf: tcp: Don't skip bpf_skops_parse_hdr() for
 3WHS ACK of Passive TFO.
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:59=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: tcp: bpf_skops_parse_hdr() runs before tcp_ack()
>   validates TFO ACK
> --
>
> commit fb9615dc425d4343a99b172d0e40c7250cffc5b7
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>
> bpf: tcp: Don't skip bpf_skops_parse_hdr() for 3WHS ACK of Passive TFO.
>
> This commit stops skipping bpf_skops_parse_hdr() in TCP_SYN_RECV when
> tp->fastopen_rsk is set so that the 3WHS ACK on a passive TFO socket can =
be
> parsed by BPF sock_ops programs.
>
> > diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> > index 61f42203dd296..1c6dfd73d9ec0 100644
> > --- a/net/ipv4/tcp_input.c
> > +++ b/net/ipv4/tcp_input.c
> > @@ -165,6 +165,9 @@ static void bpf_skops_parse_hdr(struct sock *sk, st=
ruct sk_buff *skb)
> >        */
> >       switch (sk->sk_state) {
> >       case TCP_SYN_RECV:
> > +             if (rcu_access_pointer(tp->fastopen_rsk))
> > +                     break;
> > +             fallthrough;
> >       case TCP_SYN_SENT:
> >       case TCP_LISTEN:
> >               return;
>
> [Severity: Medium]
> Can this invoke BPF_SOCK_OPS_PARSE_HDR_OPT_CB on an unvalidated ACK befor=
e
> tcp_ack() rejects it?

This is already the case for other states as well.

We can move hooks in tcp_validate_incoming() after tcp_ack(),
but this is a separate thing.


>
> For passive TFO, tcp_check_req() skips ack_seq validation, and
> tcp_rcv_state_process() calls tcp_validate_incoming() ->
> bpf_skops_parse_hdr() before tcp_ack().  An in-window segment with a bad
> ack_seq runs the callback before tcp_ack() rejects it with an RST.
>
> Programs following test_tcp_hdr_options.c treat BPF_SOCK_OPS_PARSE_HDR_OP=
T_CB
> as proof that the SYN-ACK reached the peer and clear their header-option
> callback flags.  A bogus ACK can then cause retransmitted SYN-ACKs to omi=
t
> BPF options and the real 3WHS ACK to go unparsed.
>
> Could bpf_skops_parse_hdr() be called after tcp_ack() validates the ACK,
> such as in tcp_rcv_synrecv_state_fastopen(), instead?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054342.16=
97307-1-kuniyu@google.com?part=3D1
