Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531433;
	b=0I0kOol0y9TuDC39JMPKIDXlGn6793pRjoT5Mrh3i7FfQ8frLS+RhytlFsoLgE+qLVmg
	 rCyZy2Bz4ZiC1ZW/PPTVjB3PpQorXUledU0CdFHyEhS8SEYv719koMvcBSK/vzvcKgas9
	 8NCrzKHJCg/n2c4E0OYl32t6PcB0S3o3Leq49OzUx1P+nleqJSSgHaes0ppp6Pkct8nye
	 krW33NJPRnbTZMjIBbAqPHqs6lcZSkvf+3ZNHunjJdMzPzJPaWqueiEKfzVPXKR7808Y2
	 ZmDeN7K5srJh3qMaGjBFyh9YIalBwm8QWOy9YluEDB7wrkgE0U/fe9Sz1EmrwFCYuAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EiXsG8ugTQNF0h8A+T4MkE3j4z3XPoidNEuxYYXGl4M=;
	b=2O0aZr5Y9SepmRb+yzK0BQVk3kgazd/9kbkEfleq3spzSOV3QgdCcyg76vYtXCn/7e/I
	 Jj4EEuZwFcRKEjjUhsw6jhkoC1ktS00wHOQswv9qwcLrAaOste8h1EDnXquHo4KGxLzPO
	 /EXuFEY7Po9O9OCqa5on5tGM+X9NBa99gjEzY8/4zigmA49QZjOzPUZUeTCeXgbr8gMZX
	 DvmtaJCpCDFvTiQ0qJKr/A0+gqPlEPzty2OisrGvoIdrRuSSMHQ0ci9od77wnrEgzpM3Q
	 9cnAatPV64n9Uv892tdZ3O13aC5NVt5sjJkmOcg3/G2VHhonaJ3d1jbVUcpd44yXvYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u+8Gn2/s";
	arc=none smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB28606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB28606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+8Gn2/s
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-921df1a71d5so6015356d6.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531432; x=1798136232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EiXsG8ugTQNF0h8A+T4MkE3j4z3XPoidNEuxYYXGl4M=;
        b=u+8Gn2/sdijz5WbsaGCgRrjGRXo4u1voei2XEnhr+aPfgJ+vMZzMGaY0cmmZMv+xcr
         a/09PuOBqTg0k6qKF6fTdvGEIUbXL3Lv65ELKJmzqL7J6ZX42SiCTH8qgH8mrth9WpTO
         E/IabjYlrpBziz0ZHylG4vel2IxoLDogXjErVUJOtTU3ctUHxfjhbklmrpMn862kc5tW
         N2Y0c6x+Yg8tIoHwkW4hfaEoHbwAcdki6WOZWaSnse//fOJtifM+n+IQpmf0P2jZh9Gw
         WF2pqoL/T29mk5s6sRgjZ9tw7R4nA44zbHMZEuebHl2D1S3i5QRfE+RN7IYqvLahq769
         RQoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531432; x=1798136232;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiXsG8ugTQNF0h8A+T4MkE3j4z3XPoidNEuxYYXGl4M=;
        b=fTUSGEiNHocACKHbBWItt6UFq7p9qAYParBBF9+c7fEI/SB+qqxq6agELLuFDTYb20
         /pMJ0T7RK6U1yOlM5jc0NUzOu5wnRcgVn7a0pL7UM3WdhVvTR23Lt6/7wbo7bqk1LVEn
         /cdWnKY5JZXcQmSF64EHl1K3g3eYqI5pKTE8okG1shTUok7c1pi5DUfuhpVpR+xzyftz
         +euo6FA/bIqbyHLk5EA22kZVVYVXMisbSGUz4lxl5qQPBQowzj5D5UnchHSWirHBT5Og
         +AeNpmXv1iTBLsflhqhUobI+FRi09zANJO+1it/KpTkfbsGKZsNabA+TToe9QF9q9kG9
         LbjQ==
X-Gm-Message-State: AB4q+uE7JF9uobHEA+Oq6k3458+tfxeHo/tZN9Ff9x2LjHyuPgwTIzQC
	2tjp52TkIBAfzqKgVOqhWUcuuGuUpFV8pJ6Tru/arOzNV1Fm002qiYpY
X-Gm-Gg: AZFdTZd+ZMT9J2zkjwgWvprtxANQEgL65S3X53TaZupYZOukEe0qHz8s1nArZtsDDiI
	AS1ZXvVwux1jF3y+H/4jUdJ29BCXUw2pDNaRHld5d68y7ykxhdCS4WqVKb4Moe8nE1NNU4p+ovl
	Q1C7y/eN2fCUIrOKpWK96z3i/ZBE5pJh+CCy+W1OaC7Oq6VX5WpsikTEo4Srs8Inqh2eNmkIttJ
	30YL2bHvBIVzDDmTl7Tmq0N0ffwD8WvYi/zJwjMOGYJRWmTmcAlppUVJMjI41XsbWq6D3zWgCFD
	UQPmr0wIHvDYHypZv5f/cxQ0DqkxDQBs/jMscFPzTbFUBttNGC94yzM2Q6+jrJfWHBWOeLXg3Nr
	4e6J25PxLhy4UD/WzQoozPdvRX5uavcsJjGHMEBRanGZtltRuBBm4FYpX20zAwbfth27pxHpZuq
	VgLvsF4CQ9LyIiYJohIbNx61dHLkHTZQsoJsdhSNU/gs55gMfw06QQPJLfOO+msk3DpdginM02O
	ApT4Ea/US0wrGSBejjPi6j9UWVFvTf29be48lzyU5tJZJo/xsFc/6ztfzxFKFfe8k5Dl3Uk4sfs
	zXv6ZFhUWGBXaTQKzRq15w03KClfcwhte0nPfquN3QFurJ6tjNT8Y6M5GEb6nmDFHY5tmCeuXR+
	OO4AFqLojFy67cPAQ8qRHaDuiUrB6La8ul225Okic/8y3oH24XpACDJy2vvItsQrgF1U2qzkIxf
	qpBE4=
X-Received: by 2002:a05:6214:493:b0:924:5b9e:ce34 with SMTP id 6a1803df08f44-9245b9ed2c6mr11562976d6.48.1797531431807;
        Thu, 17 Dec 2026 10:17:11 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:10::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm50260406d6.15.2026.12.17.10.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:11 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	andrii@kernel.org,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	kkd@meta.com,
	kernel-team@meta.com,
	martin.lau@kernel.org,
	yonghong.song@linux.dev,
	mason@kernel.org
Subject: Re: [PATCH bpf-next v1 09/36] selftests/bpf: Check that a kfunc fault in arena cancels the program
Date: Thu, 17 Dec 2026 19:17:10 +0100
Message-ID: <20261217181710.4065116-1-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <0c85d0948a8a945881b9bd59637a8c40520e5681eae5591c144d27868848e081@mail.kernel.org>
References: <5a5588668a48590181da57de7a5b3221ef45b204.1797527075.git.memxor@gmail.com> <0c85d0948a8a945881b9bd59637a8c40520e5681eae5591c144d27868848e081@mail.kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 7:03 PM CET, bot+bpf-ci wrote:
> [...]
> Should the #if be moved so it also covers run_traced() and
> run_kept_address(), or should they be marked __maybe_unused?

Yes, the s390x build in CI fails on this. Both helpers are marked
__maybe_unused in v2.

> [...]
