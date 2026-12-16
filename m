Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797401005;
	b=N/FBO9yB6jxaD/vAIoOmhnITD+ab16DSBaEBJWKKVsEjs7+/iadqWqKKdu8luns+tBBV
	 QS/6bfUDg0AHfluLcLNGQTlb5zmS70Oz7JYMJ+FBzum9z68Q+OMi7qj2SYeY/Gigg6ETo
	 ZiV2SZLzwH/LGUCIwtQu9H96egYP0NL9z8r6mjtrFux8WJTcL2gpCCZrjKgyxV0/PtMaQ
	 p6x4MbX2RFOad4aPm4gZetUywAd2VtvuNUZDX42DnewTslfrkyk0fXGkx76PpT5Zudg7T
	 aLAqHyDSOhmNmAiaJqSkNe6mz86/uLisNZdDzQegS3DmwSFIMUaqq+yknwIy2LMwKZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dQNlJR8+eNg4NIbg2oylZRVuqhCmAE8uUj7hxr/OhSA=;
	b=yFI2VNNp6zO2y/XvUxHbsX2j/3yYKigGSR2KWIbZ4Ro+mqh+AKEY75xFRugJtBWzQbD3
	 rpubVEZISR0FkJfrDLkI1oM40MNIK5Eay37obC9UaAmxrq8AOn4jtTzWaNKKF5COnBEjt
	 BzSY/lRc8b2Cla3UQqjuCinmkAwWLcyKqE0Up4TUo6w9Aix3Mn/nrilDS1U+WWpvhHzO/
	 uQ/LjCnBLKk8W7hdyNb9g2xeINXqLaPr5EcNX1DBjQ8c7e7yL6OW/riDI/4Vvf+ZN3/t2
	 nabhX29ykcGD5eYFzu6JYcfIQLcigk+zuL4wv1XfESGIh9wamUtCwP00YbUMV+xLVbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NCW332i1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDED9606A31F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 06:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDED9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NCW332i1
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2952851eec.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 22:03:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797401004; cv=none;
        d=google.com; s=arc-20260327;
        b=OZzT4ut4IQZflnAdzZJVYtmbV9tX+qpL9inTeBkoLMQ0wMrDRLDxHV/XyiEHG3F6uM
         p4XA5Qf2JexORkTYwSzPdyaZD9x5cawO9ooKJP6nthU6FDD+0huaH9R+AQ1USG7EW2NH
         kx2hTONqIUTo/O8A8/2ELwdWYQyTvUCxbXFG40O4qIwIPw4jzAH+kfDRwSaOTD2j0vX9
         4VwmaELlM8OL1Wk5C1Pg/fIbBcschj65+pbI7UZvvpIaxAopfq0vm33S13WcdUsqsho4
         hXWVuxFD7qrlJRxTBGluFI08KuuXMAF1aIVcm1IJ2JRMVwsPPmmpNNl0bbWj506saU/o
         1ejA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dQNlJR8+eNg4NIbg2oylZRVuqhCmAE8uUj7hxr/OhSA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=iJSU7+CPCpzIJz5nWqV+tXGMc09gJrFyjDv0CFuGLovP8WQkKPTrDR7U5lWHejNhXd
         xR80mgoQnGOQMeshhdYGjYY1sziWgRGh91M7IDB9BSmfIQ/iErcFBgN2a4PGthGtd6+h
         AdSWs3EWNI/N6Dzg9hP6296dyJ2e6vWd+Yz7uaPONdEywQb+AyQexUt923NJqNIAQTgO
         Vq/qfYegJID3Hu1jcYudTCWpPrsuS+wOtGprMHBJKaVjjBn20sJjZDo/5gjSZlQ9l9CO
         HtDQrcmfeJaPi+B1zvpcSL01hDp2DuEPBmVjOjjOlIlMi+d5Qoo13oPTysPi7RnN69eo
         54bA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797401004; x=1798005804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dQNlJR8+eNg4NIbg2oylZRVuqhCmAE8uUj7hxr/OhSA=;
        b=NCW332i1SDB26sZOeNKFLrR2J/O9S5lvpyA8f4S0WmF6uAd76K7OZBQn6StgxqDdBM
         tK61PkvNfzsbPxxXh/ZaETg/e+TlfXflPwfQUGqpt2TuzRN30maqqJhz23yOnljUF1tB
         FDO8u9Gha9XSvGyZPRFAdVd6XN3a7vzAHU32RNyH8Io2XFmb9d8Lmx75CEZi0KT0odNW
         PpuBjText0/JgCIY6CzBb0JwaMoscjf2ZDcIfThyZTHMDWhq0hFm9znWMIjK17WSVXdz
         IUn6uq28w+IH3HcA1hjbVws11NLCee9mAuZL6DtJSef5nqgLaN43EMdiB+tX5jqVI0e9
         jArw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401004; x=1798005804;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dQNlJR8+eNg4NIbg2oylZRVuqhCmAE8uUj7hxr/OhSA=;
        b=S5DP5ffRf3g5uy0Jhm4ouamvRS7VjfmCl7u0CeJcxz2tjE5L/qVyGJjr7HQIDxG2KU
         cjtdMwPsA5Ev6hVP8F3syn9fNsi73V5jLkaQccL5p9UU01q9ua3M0Wr/czE5Nri8X8LI
         MeDyCzLdUFdRlyHSZpscAU4EgYBtD51zz3cZojDVr/I25oe4h853xy1Z1tdkgYCXYq4u
         56jKurvidDIgRXr5o1AoYW7WJfPeKPwib4lZZCVj7ALyTP2VmT8Tb306uMYOkoGx3Ppb
         6qX6vnMLFQdrESm24vjBikw0l7O9etUMTVFbQzd2QJH3GPB+0s+l8tUJxvx7vFmWRgE9
         Vh8A==
X-Gm-Message-State: AB4q+uH3rGZ1xWTrXhYoZZPhqn17Cj9sz7SZDQDbJyIMU1Vey8iET/Wl
	vMwU7cFGIqnrC5j9Bw2z/PFD4X+4NmcaKp2LOssBexcfzOFOYKSy2VwPYA/08TZS1GJi3W/9KJc
	tRjkFAjXcGEcoL3pgmE7SkTwNuPlknVgKeqFFOU6D
X-Gm-Gg: AZFdTZesvC3DsX3IRT/5iyMtG2UcPhnFH/Ehp0U5QumW+LK57RTpQgmiHR6lDdeUPor
	/YRfuRGQc+FfDMGeC3EopqVH0WU00ouKtRxr8OvcACbakTRpeyDRkPo6vrk+TNF/lj52uHc28j6
	2cV2YEYAQCFSVtoybrpw5lhc9dK0Np60Oh3c1l2oJ3ZcMTKWYzfvXsxinFr9rCuO48nATzzI5fr
	vlJG4cZ+jyGy3Z7lmOb9UnFzyKrHG1rbga9Y9sMzdr+2mzyPIMKhAEBXaUZPMyXuH06JlTbws7t
	5t78SaVxj10f8cfYTsS1ojq5WOZRChFw0yzbUwKytWiigslVrRQ0PPvrOdk+UzDepR2ox8XIsEG
	Y2AFsHfEcUvYxxwZ22i8d63bkFAVnyS0lh28dAwUguLppLxxpilcDnADgiZiuVnDYgxbbUPmgT3
	BDvoizOaZGQYlyWrQjBqozh41zx09RsHLgoEWaL5P/ZYJTo5MXYl13OO25MAEHu2Y1nFjv98gfD
	SmWzdciuG9WP4lzSJwf6xaet5Hz
X-Received: by 2002:a05:7300:d13:b0:389:aca0:ed41 with SMTP id
 5a478bee46e88-38a54445c54mr2232484eec.27.1797401003199; Tue, 15 Dec 2026
 22:03:23 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216054342.1697307-1-kuniyu@google.com> <20261216054342.1697307-3-kuniyu@google.com>
 <sashiko-outbox-272232@kernel.org>
In-Reply-To: <sashiko-outbox-272232@kernel.org>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 22:03:11 -0800
X-Gm-Features: Aa3M54rzmtnt70mgk6PZeoOFDyPZBFyE6ztQlUyTMHVDaCw66XGZkgfoEG0PE-g
Message-ID: <CAAVpQUCQ9hBiJ6eKDAAa8r7+i=4Q8Jq0yMUAWYONwD==m0xj6Q@mail.gmail.com>
Subject: Re: [PATCH v1 bpf 2/3] bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr()
 for 3WHS ACK of Passive TFO.
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:59=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] bpf: tcp: parse_hdr() runs before tcp_ack() on passive TFO
> --
>
> commit cb58dd1832564d7dfc5293e8d70dd3c51cdf58b0
> Author: Kuniyuki Iwashima <kuniyu@google.com>
>
> bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr() for 3WHS ACK of Passive TFO.
>
> This commit updates bpf_tcp_ops_parse_hdr() so that it does not return
> early in TCP_SYN_RECV when tp->fastopen_rsk is set, allowing the
> parse_hdr hook to run for Passive TFO connections.
>
> > diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> > index 1c6dfd73d9ec0..1041f6bbee2da 100644
> > --- a/net/ipv4/tcp_input.c
> > +++ b/net/ipv4/tcp_input.c
> > @@ -224,15 +224,18 @@ static void bpf_tcp_ops_parse_hdr(struct sock *sk=
, struct sk_buff *skb)
> >       if (!cgroup_bpf_enabled(CGROUP_TCP_SOCK_OPS))
> >               return;
> >
> > +     tp =3D tcp_sk(sk);
> > +
> >       switch (sk->sk_state) {
> >       case TCP_SYN_RECV:
> > +             if (rcu_access_pointer(tp->fastopen_rsk))
> > +                     break;
> > +             fallthrough;
> >       case TCP_SYN_SENT:
> >       case TCP_LISTEN:
> >               return;
> >       }
>
> [Severity: Medium]
> Can this invoke bpf_tcp_ops.parse_hdr on an ACK with an invalid ack_seq
> before the 3WHS completes?

Same comment from the previous patch applies here.


>
> For a Passive TFO socket in TCP_SYN_RECV, tcp_check_req() skips ack_seq
> validation when fastopen is true and returns sk for any in-window ACK.
> tcp_rcv_state_process() then calls tcp_validate_incoming(), which runs
> bpf_tcp_ops_parse_hdr(), before calling tcp_ack().
>
> If tcp_ack() then rejects that packet with an RST, the socket stays in
> TCP_SYN_RECV after parse_hdr has already run.  A BPF program that clears
> WRITE_HDR_OPT or PARSE_HDR_OPT_ALL in parse_hdr will stop writing
> options on SYN-ACK retransmissions and miss the real 3WHS ACK.
>
> Calling bpf_tcp_ops_parse_hdr() only after tcp_ack() succeeds in the
> TCP_SYN_RECV fastopen path (around tcp_rcv_synrecv_state_fastopen())
> would avoid running it on rejected packets.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054342.16=
97307-1-kuniyu@google.com?part=3D2
