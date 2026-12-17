Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478722;
	b=WDKT1+uW05vpe9vxGF2cObpSwD7Zu9AgQJ/6FK8TwcECaer27+Cv2gccQHPRTWKEfgVC
	 Owgf+fQ269DTZoGBjhduTJauGBZWWEgGoJN937IWdW2VzOFpmEj09unuiEk9xBUdEN5dv
	 +rCH5ugE+WTnmXi/cmHkeiTpb+FNBtusRHhkETNhXXe6vwa0veed6IvwnF4QluBN3l04k
	 AbZZQpDkic1TbchOi6vzqL88uEOmpTbXmcUgqKYDOwnDS04xRMj/H3OP5dv0IkJgBbOA8
	 /nDz2eLToSe0nRYDAEknWe7AJQdYemR8sCU1ikKm0bh+2PakKp0zUaly2D/OvfGZLzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OqP13xq6PHvPPBtdKYUcGCPNyaA2SOwObeJ/vHvw9s8=;
	b=5gRNkkFVmSpPe15hUIVkgHQ34QV3tdYMXDOTzQ4EjSTTe4b1AsWnaaj8TCsUW1JhWBsL
	 4XKMDi+3yszPfsxlzS8b1Fg73uDhacJsQePKI0+1h4SCYI0Izq5EgINDd4adOYVj4UYzN
	 HsW1kRM5NJorNg7eWvg2TaSOVDmmP1w1iKiJOC9pALhE41rh7H2WTqdNadC1WZlV6dmIT
	 Cl2JoS2N/9QupHUWDy5xF4gzwFPCqS+N6TARQmK1rzcOnGtn4nBNtwltjkC4D+e0Iq1l7
	 uKKZkqOB1bKSdJB9lW9tCYbgwI11ERyskMxPMtwQRmE4Kck0LrjkEKtuQZXmTiozpmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="lGp/FqB2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CA7606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 03:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lGp/FqB2
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso285260c88.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 19:38:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478721; cv=none;
        d=google.com; s=arc-20260327;
        b=U/zMJsuqG0ZfKJBaKMTHmgh+b7RV0FF6eodr78El/bKwtb8jMttZoHvjQUal+kFcgI
         y6B2StJ2kYkonwlxUz87YBto+3pYWP1il+T5QIVGEwZY1omHiZtbxblTtFckYp+J4BBU
         fKEd1KTa1CGN7Vp7I4x8F2A9rjWgAtIePdT9SH0j9oSHPSHr7a+tSTsUa+mbvWUAruM2
         zNI53bsOLpMo+fMf2OfuLTdnEjLPulyMa+uVThLKw36V5iXnohnLuT5JWNJakFy/eP3x
         ItPaV1Uw2VLxT2Kz/BwlHewfVl32K/zB2dpB8sNP2f8ofcv+i4liEkYdLmH4ivuP741z
         XWcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OqP13xq6PHvPPBtdKYUcGCPNyaA2SOwObeJ/vHvw9s8=;
        fh=2V11E9Bm1qaIpHVip6C6TBAP9IF9gAjQckm2GA4bokI=;
        b=Z4PS1PR+z8geU7FW4qZINmETfZjEVbJk+Qg6H017rVkgdVTzM1zqAXh1oAlHAqArv3
         fGJJpHjJfSrPmqwczE/md6XOA6joSJbBQnTHcQiWye4s99TOLk8qT3kpaIo6DnmYV5ec
         d1HyP7B0HE0bUnPVbvOSrlqcZmLclUxN9Zp3iC/ZiP7n2h71sgy8ig383NXcGU7YFPYU
         AOYTZB1qaheEUbB5kPNzZIwVyefwpFczf42AJADsWygJGKYJxc8n0O+cWqtQ8HdABiSl
         RG65tkS33PrU+jJG0BTGRYzHn/1lzw+T3BxjrT2V1t/vLsCWOTcEGD0mQHswzR846LYk
         jPHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478721; x=1798083521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OqP13xq6PHvPPBtdKYUcGCPNyaA2SOwObeJ/vHvw9s8=;
        b=lGp/FqB2JoHZSXFZP+/7WX4p4vRc9QZS0VDEiNnn3d2EiC1E6j3asoK7vq0Zr4zxZU
         z+R6/n3pOQt0/UC1/RsoPUkWvtbB2qERTPxM+ROUIGayPXmro2SbkB9dddBoF9Gifty5
         +VoIiiLZg7MMZDP8o1aQk39OiBab0bhBiwTyh2NeDuiOfGRA/obsPG1dRUlJ3A8RL7TO
         gm6jMc5rs7pXsedZYUfEfOJdGzHw0thjtz9SxfjjPDGxy815VXAGcnU8lsse4H0JOaaq
         WAcMmv6SKFhfhHthvEiWLr1HSHqb0zAU7WR9IlK1bilcodRecCqaXWfJRIDLlVE4iKg7
         Kgew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478721; x=1798083521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OqP13xq6PHvPPBtdKYUcGCPNyaA2SOwObeJ/vHvw9s8=;
        b=05dhEXjCR5ZizrRaKcTo20GApOLPCd1oIMBzowW7RQ2Sf1t/MFPaUGMwcKCV9hVL2b
         XJN8sDSwVQ3dLw+EqVLu91M+gxDVBd23ph8VFB3ekE5lyLAFJOChoKe8T6E4CP7mCWEG
         bW+OTHFsKECiOyNziQSHVUYtAvLzS9zbfn0Xf/F6pgQMSKUe5810SsEUfi6R+Z6EiIPE
         TCyFZkz+dkNwVRr2vMAMa3GOjvZuVubf7NKfhBetn9W+03lx8PhpJT0BDSpfwTINDjSn
         bVx1ljjPG5XSU/wHC40LBe10F1537tUr5G9Hg/jXDjE9o5ci262bBDZrLeTb2i3BUG8q
         aSPg==
X-Forwarded-Encrypted: i=1; AL+hErHv4GZf0YGN2SnQRdgEE+fhP6Xirzh9jHzfjUp15e6zzB4yyWWiikaF39f9sArLnkvW578=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUea0PBHZcp7ZO7+UYXwyvnGJ+tEWt/7W1QIUCjJmX6H2kw3Iz
	1MbZNsYxILC1knRZVifRoyC7jjgPhloQSsTRFBP+jDoezYdzeH2i2pR5E3hhCWjZhKDoId9AjZ4
	HNWFyfDxh2uHXaVMLwgTr0j4uif/LfkNA2DJWohhh
X-Gm-Gg: AZFdTZfrcdwzXLK5N0iCVrBoFW1qBXpRkSv/TTnUE5e38Fyu4qRApWpjjstP4SqRq0P
	5oSPWRWTY3MPi31PJ3ognS3Hp4Sz6RsYijTZfUdwJY43g42+6N8eNCBt8E+9o2nMACjUZE5RulY
	5RivVEIaaye5dOjtNByfcB4rxxImHYB6wrZjGDSKuGQOWImDqpLUdmR2mtNmL07W9ZHdYyJ1NQE
	KleqOqV0cMlDScDD9p3e0uhFn/lvj0fXgVorqiYTktGug+i1CcxZo1QL1s7k2mMhfr+bRhRCNH0
	KES+1uUmCRFx86cwKXVmVBd5MviVNWtQKp3W85O0WvqrYGhv1b4X1cGMra3nGF4E07JvJZgkLs+
	zNm2o6bsllYA+OFzKvociUwH9PbPodBmVQWXPwYXrMlkc/rRUf/tKJ7LBlsgu69p8J3s1AOm+OW
	54zuMI4M7IrvSClWSmdtl90aEZ0i2v52g/c/UYYMZim1tRyBdKDfevKiQAjZ93OfrJKSbM4A==
X-Received: by 2002:a05:701a:6955:20b0:1b8:fd6c:9cf1 with SMTP id
 a92af1059eb24-1bc0a21fd2dmr422070c88.6.1797478720640; Wed, 16 Dec 2026
 19:38:40 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216054342.1697307-1-kuniyu@google.com> <20261216054342.1697307-4-kuniyu@google.com>
 <361493ac-39c6-4137-92e2-aa36a8057226@linux.dev> <DNMBNI6EYAYM.2Z0CIZ7MEPK76@gmail.com>
In-Reply-To: <DNMBNI6EYAYM.2Z0CIZ7MEPK76@gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Wed, 16 Dec 2026 19:38:29 -0800
X-Gm-Features: Aa3M54rt1jP-a5pF8_o5U6_wauSdmT4NFLSSJyubMRdzgPLnVyLFshVLUSKaGyk
Message-ID: <CAAVpQUDxaMpuRx+dkzdVAD47c1L9w=BMrwKV73sugww-sabk9A@mail.gmail.com>
Subject: Re: [PATCH v1 bpf 3/3] selftest: bpf: Parse 3WHS ACK for Passive TFO.
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Eric Dumazet <edumazet@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Amery Hung <ameryhung@gmail.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, bpf@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:09=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue Dec 15, 2026 at 11:06 PM PST, Jiayuan Chen wrote:
> >
> >
> > On 12/16/26 1:43 PM, Kuniyuki Iwashima wrote:
> >> Currently, no test covers the scenario that preceding commits fixed.
> >>
> >> Let's add a test case in bpf_tcp_ops_hdr.c to see if 3WHS ACK for
> >> Passive TFO can be parsed.
> >>
> >> We could add the same test case for legacy SOCK_OPS later if really
> >> needed.
> >>
> >> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> >> ---
> >>  .../bpf/prog_tests/bpf_tcp_ops_hdr.c          | 92 ++++++++++++++++++=
-
> >>  1 file changed, 91 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c =
b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> >> index 244605e69e40..4f7302422f4f 100644
> >> --- a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> >> +++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> >> @@ -71,7 +71,97 @@ static void run_hdr_opt(void)
> >>      close(cgroup_fd);
> >>  }
> >>
> >> +static int wait_for_estab(int fd)
> >> +{
> >> +    struct tcp_info info;
> >> +    socklen_t len;
> >> +    int i;
> >> +
> >> +    for (i =3D 0; i < 100; i++) {
> >> +            len =3D sizeof(info);
> >> +            if (getsockopt(fd, SOL_TCP, TCP_INFO, &info, &len))
> >> +                    return -1;
> >> +            if (info.tcpi_state =3D=3D TCP_ESTABLISHED)
> >> +                    return 0;
> >> +            usleep(1000);
> >
> >
> > Please use a busy loop with usleep; the framework has its own watchdog.
> >
> > Nowadays, the host running BPF CI is under high load, and we have obser=
ved many
> > connect timeouts even when the timeout is set to 1s. This is especially=
 true for s390x,
> > which is just an emulator.

Good to know that.


>
> Agree. Applied first two fixes without selftest. It's not really
> necessary anyway.

yeah, it's mostly to verify the fix by myself, thanks !
