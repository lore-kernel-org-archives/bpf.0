Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797997222;
	b=ecfNS3d9gPL5YrjMbPwSDUx1BZXDb12uUhb2aian+yg7Suzjsf/SgmPGKHhwZd48L2oT
	 ZtlsaT6p1l+HKw+vu6E3F5QRHSgSvkjRFTWd2iWlWwTuD/3vNreRYa0lbUL7lFTHyOsgx
	 hKTjx7S+rMlj1pgGVLZDVBLbtMeEO9eKSGB8VPMTW7LD0BOTSfPXh7Ryt7WJI70CAkeU7
	 IZUnCztY8WJS5CS4HSS8E+BgjNZhGEX9/KsEPr3RosgzwMSxW7Lm95e0h7CfiBPT4Zl8t
	 EVUd6lEj2qHiXrsCGFi2re5lOdF0uiL7Hp0api0xR2bAyK+Zdr/Tvdwq+uLItp6FCpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
	b=dtcwfwc0yPpJK7IF+cWq0CHsWc2faifY2T9MaqLFRiKLVghh3hd+aB4wZP0zy+IwNCuN
	 kLpm92N8E2lf0xfgYyckvd+uY3hBaZhta6B4imoWK8ei526QL1YRNotuXDyn1LqQXZdQ8
	 CERjPNnEXRRvkGOF952rOyNi5r3yiHxy/By6VqqpddcABBZwCmIM1r7GRZxncJJKdtyLy
	 5s7iBsmFPvYOQjP40U4a4WmrSGcdy5xwhOPbENL/4yTAWUh/+9Nr4NiLXaeOZfF0K96lA
	 tccu37Bh4B96+ZQIHqvq5bAN6f7LSNxQdTMJD5f+E7eOA+su8tzl6ZI8nXVlluOPImA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrDdTZq8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26960606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26960606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrDdTZq8
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c599178442fso221353266b.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 19:40:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797997220; cv=none;
        d=google.com; s=arc-20260327;
        b=Fm887mBAXSDg7nTKg/6TpDY6TNv9aAiceM87RyTa5/IDxvm4kCNOqKGmcWM63dDVcZ
         AtRHiPM1NUHigP5hudwPKj64pFjB4aefs0IFKnsH20Yd00mx+Bp2D5kUGDM4dh3RlqQY
         nSBIxkCdYO0Nos2vHpHVBR+Q/vQg7eLqX8qydZeSX3dSxXIsbZubOzJYsvCy8xsn+CmG
         F1acI+aLvcx3VL4HjnHwqqyKBoxIWQOhzhGFC7GiF67unDAVLvRfqxtQLfyHK9e6Kwq7
         gCpZEe7NZwpu6fWxxP8TdFcWxGTjYiGaij5NLmoOkUetWcvFk+mCPQeFeBQcoaEeHfls
         nJiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
        fh=bP9Qs4G9/mFcz+0kfsqGEWW7/Svi3D2relOQVQaxQtk=;
        b=GtUihzBTo/pR4tjZoUlI8DLzHTvMrTUCSLypLFzuo/ruEraDWbZehBCwOdr4SHbl1Q
         xxXFd1C4bVE8H9PnMswqQTo6nfWOSAjr3WyTbx41qUKWYnISUz4pl6FnbzwrI9ssttZm
         gdB83YBSHmKhEtZ1xsl7wJXXkUi4wVFxZFpnZ/NZZG/7QBUyMkOP4+7+pugMQGlzsxzd
         k/tfvfip0UG1ZtoA4zulD9XCtizRV/JP0DEqOLBQBzg8pFU7PIc/1D1u3j33SeEpqxTp
         F+iigDSFTQp/DG4Pee0RLsWnL5bTvV/eN+KuxNWOA+tsFaQU+LE3rYHZWl50UQjRIW0v
         XlLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997220; x=1798602020; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
        b=FrDdTZq8DPmmmGd7KcEXnFxvX9zvdHFdn8CfzQCrX9RDFwK+d2LG+Xkq1c6c97FzrR
         X9nMUMF9u1JSqEZdDaLu4DsTNeegljolIxttPjMIBFlZxs4ZMPVbVhddw+xJ9xXVkq2h
         SSeHYRNN29HGPawt/q7Gg3Jb9WIK/DviDWGeuYm4hZ+JKGF5c8zA/ZqSY77SKvyDf9wf
         oaJjsFdWSCQcIrPs7k8aywLM8NVj4HWhp5F7odWNVeZ14p0gDbQrWnhhrm3706kr6RCm
         JkzdbBUaShuijC02JZbcc6jxeUF/fYPziDX5EgxoxB1zGci75Rsim+atx8ei+L+lQnQ/
         HwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997220; x=1798602020;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
        b=k1YyH7IzdPIs1tCqXGV1OBmHCIeXGCSK4Lca+2R0Ylfd98OMyzujMxQnm6Byp+BJRN
         NDST61QNn8e4M04DiHhUSZEl9bbSRA7nY6R0mzRni/x5JUqPoxi3MEeRBE2Mu6u+fyqO
         7T3mDaKEUO+7rNL1cnroTSChfma/BkRoTfo9tAjyEsx99HADG+57INuDc8bMQHwh9472
         7T0F6W5FI+aIVKIuJNIRCBCjCwzp2Tacoml002AVALyZbE8G0/MzwXJrYK5OX1pRQoJ8
         3EAw/bj1YY+uMyQF1sQpyztcnobw6NxckKlS8NWmMvVdajElC4u1SwMni1QqVAoGvT1u
         CwvA==
X-Forwarded-Encrypted: i=1; AL+hErHPGkmbnHaosbrcfX075CjHxbu5kjZmKtLOcvcoCKbFFMyTB0rAhxkur476CpPoWn0e3K8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0vh15+FCISp55fS4sK8mxObD5IIoElpdVjQHaPR/L15ZjGtmu
	mI/ucqg1ez/2CBfJf+rnM9czg2mqS2v1NztGRfsTeWWk5AFmdsGa/jdI1uuvH8p+gaXFZDy05u7
	1Hp9siGtoOKKqYVxyLz1Lor24sy3g8l4=
X-Gm-Gg: AZFdTZfKEIU4aieLfM6C6x1E3Sptw5hrOQRp5tPuWKcOjbMyawtv/XqNyQ2Kw7JQ+Mx
	yKHOj8W/bprWvY7FtmGfleueLo6QI//LAgX2hIIwGorLItRHPc3x1fqpPfJDCIclGu9LQZi2Xjh
	x0vVbmtlPWvZO4bgC1qW7akzFRnJDr/K5kAiPZbKzbgHa10bVfcZneb1Ii3AoMtGgs31i32e3MF
	1c/TRShkgr+YXe2jbnBGusMtVefG2OvDsLyKg6mxraDoNtF0V8uZzj5VCZpf+imjw9O/Pv3CNLH
	I2c0HI4vivGc26meC/fs5iIZ2edZCJu6M7+Kq+/4GgiPx2OHb4PfGgCu+DHjvQUMfdxdBdfttFE
	0usl9Tz0uZz20Z4m2EwO2imwZnGnIEUjFZedUdMwKXRGZyoYniWIls6G90w==
X-Received: by 2002:a17:907:9605:b0:c56:6835:d7ec with SMTP id
 a640c23a62f3a-c59ea4d2e75mr261569166b.0.1797997220403; Tue, 22 Dec 2026
 19:40:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
 <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
In-Reply-To: <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Tue, 22 Dec 2026 22:40:07 -0500
X-Gm-Features: Aa3M54pTn1KbOMauEvk7mrQkEgdYvwR-Mc-IiFNdlnjtKhNnXKJjvnJFEaO7NX0
Message-ID: <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 04:38 PM Alexei Starovoitov wrote:
> That's bpf-next from Nov 12.
> Pls rerun the test on the current bpf-next.

Done on bpf-next 204d9a62039b. Both patches apply there unchanged.
Under QEMU, as before:

32-bit, ./test_progs -t jit_insns

  without: #204/33  jit_insns/movsx:FAIL
           Summary: 0/39 PASSED, 0 SKIPPED, 2/13 FAILED
  with:    #204/33  jit_insns/movsx:OK
           Summary: 0/40 PASSED, 0 SKIPPED, 2/12 FAILED

64-bit, ./test_progs -t jit_insns -d jit_insns/helper_calls

  without: #204/33  jit_insns/movsx:FAIL
           Summary: 1/45 PASSED, 0 SKIPPED, 1/6 FAILED
  with:    #204/33  jit_insns/movsx:OK
           Summary: 1/46 PASSED, 0 SKIPPED, 1/5 FAILED

movsx is the only subtest whose result changes, on both kernels.

Regards,
Nicholas
