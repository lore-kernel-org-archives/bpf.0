Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446311;
	b=2tsy6bbMHvSyQsUa2ZK0boTAXh/YwnY4/M12FzMk/W/wA1coeyotN61Cu8O1+MhmIkpu
	 79WwoMBD5L+N3yGgwBvme8fAaP6EAxhASs8Fve1WKHvu89MGALyQLEtmFpKYrMEg0EPL9
	 KF/dMdWP0E9cx8qun7RctxT/SkCL38cr2Zmg0ktsbCvcnkvfopHEaiu94mZpj41YZy3bv
	 6JiQoIUBTHgIswPAVTDL0Rju8maIs49zSIZvIfgQt0tl3ku4rlHISZuVJp4qDUscAsJk9
	 iZH4EvWXM5rqhW1y2k/VMIR7FIdYpYt6XeCIIZX4Vp0YuQNb6v2OlmOx43Cugwqf+oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9kvZtwMNpAPLolTOKNLSwkrTUVP6pPS+miRKKmIwH44=;
	b=G+ZN6XyJrlGS8dlyVRIi6BNyGcoxIjg4maQQMYr3Qq8flk3l+n343lezTB9fTtgFHQHf
	 wlesqRW1PkxiVsc5vAs+YX7olQ3NdW7NNRdshuKsTLjX0XP5hLD2IhQlQJXio2XbvfUDF
	 1vacy7GvxYUuIlZUtlBwmpJvE0OZIAuL2C8wrHOoGqNYWQYAik1bt7LmWjF1Dpd6lTCjX
	 QhcJMe8WIEvVfBr1cFv9PLAF513wUQvYMfTF1QlW2A2t9tSm/e7hSBjpCcIp9kozdysI9
	 vpOE37LKskvJG48vp9NEbfdeaZ4CL6eHzauCDk2sRfoA/zNgx1V67/v7yWYEUJOmyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT1sSB+Z;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42560606A32D
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 04:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42560606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT1sSB+Z
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a9f9473029so1011218b3a.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 20:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796446310; x=1797051110; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9kvZtwMNpAPLolTOKNLSwkrTUVP6pPS+miRKKmIwH44=;
        b=bT1sSB+ZoExM3wU0R8lNnVnfnxi3PUv4bXev1JuBMWFZE9w7kdeFq3Q8wfkYhLSe67
         QjrB/Ufzd6jb5e9pgljh0gL5V8P7wcieJm2chxBqLv8g6+Ami2Ikf2Hot23x2f8bvHZ6
         1vcNqNOAMKiKlcRcHipBiijnWBlnXXoBr4x3aMtdO84zCxvT2fVqhmNp9m1bSIuzntdR
         0G1KYNMzaNBiEymz3S/BIvaCEt04+IIpE+gfU8DoSFKDaW6jwlgPFZAWoAD9946QGLC5
         1rgGHjL4f1rxRwTPeJIzbySRYsC5kC0VNrdjJPl65S/TQJUmx7dS4rqTl1u2RNeQa6x+
         nbZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796446310; x=1797051110;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kvZtwMNpAPLolTOKNLSwkrTUVP6pPS+miRKKmIwH44=;
        b=wZylr0ow91m5BanTds/iay+kFnNZIq6PVU39ipTt8gFtyYqvKRcP4JpGCj7OhrOQSt
         ytzhWCtf7PXPGhZvY5KRdmB0cFu3s0FE8wPOVv2v0bHnQHMGWPex1+hlcY1ZA204Fwa7
         Fw2nWcewzipaAvwByHKzYnWJ6CK1yKEqVnOnqw8WHLgGtPtCdd5GtgI5rbfVo65gDmqY
         dExdD6MnUt/k9GQ2zSJnYyORdgNWKBbG6GD8zryk44BCPpz7onRop4xPMUPOOzBghorY
         Cr/xztm99s6hycedVh0UBEEPltvnEchcsdrIekSNQAA/lC6j8DGdaRAJ/L7MmabiJfb9
         602w==
X-Gm-Message-State: APuU4Z/cPfaznyRm7gopyUqxTlZm06+QMZxdSUZLtPlWJGFVJwkDL5jD
	rWju+MARwvEtvpQo3PX8K8l2qACSwcPsWRvLlI7bu0ZR6xvSfpwTPYiu
X-Gm-Gg: AZFdTZdruOL3+sb7pes3g+rvO4OI8mAnr1WPOpTpfiMu13aRmah4YRYA4ojAD3XG7BF
	/GRrCKhlAfkRJ2zFePTpIDXc4de38NuGkQmU/Vy5mWu7CBZGLzoUgMlNjJ3iWiYxbW+TqN+i9Vn
	xzJF+kX5L1xlG/PeTmU6360HAAKmo7TJOi+baShf8AP0Q+zytMjOw2/uqli2i7zFPcmkRQN0uVz
	8wiGQiX0gFg5OI5Z8MYh11QBORZEueA564qONtTQ+Ymfl39eI8ZxnNymBA1n5oTu2LhLHWJFk1x
	dnjaL6ABaZ0ZVg5qnGoXZq+F5tKNZnXDhd2JScauKtLgCfFSadYHOBTsp1XiJE3h4lKVqdVfBpn
	V+CsOxsRwFym0sGSaKt2/7QIzGV5LdnkUbB9xzUGdd7GXVhq9SnABjTmMUOlXeVqzHsPIRZ/JoG
	11GwGuh4NrKGKUTuNHcGd1/5zCr+3O6f7rxHVPK93JNTtwexNiTU7jsR0KLfB7O+ebFIQaeMBaJ
	6CXVfEwucT6VsWuQrfuUTbU/P82zM5o/dFsyZIjoe6RJbQk84Z1+J+n8Ujd27hQY4xoaUPXXfiF
	eiJ4cwhb2ib86yrYD3vU2IwdNTQ7HdNp+R+yyQQhJk0LqhQlN8NwPwmgJOwuA8clpC3t9WZuZIr
	wXmRoAZEQQ7QBlBNMsQp7Ax9JBkCc1+HAhA==
X-Received: by 2002:a05:6a00:39a3:b0:8b1:3137:d78b with SMTP id d2e1a72fcca58-8de2e3dca71mr3600308b3a.48.1796446310261;
        Fri, 04 Dec 2026 20:51:50 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de135933f6sm2674080b3a.50.2026.12.04.20.51.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:51:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:51:49 +0000
Message-Id: <DNCJ2HIRGUSU.19RJQE3WO4QTZ@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: <bpf@vger.kernel.org>, <loongarch@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 0/4] selftests/bpf: Handle unexpected
 failures on unsupported hardware
In-Reply-To: <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
References: <20261116035907.4215-1-yangtiezhu@loongson.cn> <cd9c378d-fd48-facb-2190-9e7773f162c9@loongson.cn> <DNASQAL4SCCB.2FSZNY7167QWD@gmail.com> <143195c4-835b-3237-332a-21b0c1fb077f@loongson.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 09:08 PM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS is not always set on arm,
> loongarch, m68k and riscv:

selftests/bpf/config.riscv64 has
CONFIG_RISCV_EFFICIENT_UNALIGNED_ACCESS=y
x86_64, aarch64, s390x and ppc64el select it always.
So every config.<arch> of the selftests has it.

> Would you be open to taking these three patches as a separate series?
> If yes, I will send v4 for them; if not, I will drop them too.

No. Pls drop them too.
