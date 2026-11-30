Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069667;
	b=slPEYGD5atiGixTkO3MG4q6G5fslxLDBZSd0fWfjHTu5VEHOEbXUj0m4FMyL4z7qdWtw
	 tqhSg7YpUdl61d7rijj1PWX6CukwMV8ZVkqnl4h/WGnCra9tAoR6piPZyh90goaf9UG8O
	 fcjoUyS496bqadP24OviTWH8NEBVCZPq2h0luwfXB0gcbnrUKFE96lPbIyWddmuJ9UMVQ
	 5zPPM8Fdp4qYMR4a1yY/pWzuD+qpfSZToGqOH81wRdV4psPGgNLQFiM/wjybVufQyF42m
	 5qCaXIS5zFlp6vTK0LvlMsm/SqkDbAyHh/ZUXn1FTTcCq8E+tJN7M5Q1LF6Wtn1BHTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QYL8eFkH1eF21rHj+4DtVy+nOGHduRst7HjiFTTr5JY=;
	b=i/f6Nj6iLcwhRm40QmA/jrhVgBGDUHQc9641jyBA3CPpqu577UAmks7rLuch6G5tr+BV
	 oh9tsmHeimCTzYMNgmEtLlQG+3pvTEQ+5XGtnWDbi5Swoy6vBvs7hWJa3TxtjlDt/5mjA
	 ers/LxNru/k6qLJAAI9CyRvAJrp2hyMzXLfU1OkVoODX+sWDDpLpbSBSrcbVJivimU9rx
	 JYyb8mMyG3KkQKksfxzfhnbMft3rG6ogYdtp9ffUArcaBmjIr3pfqWpLzxaayOQVhXXeh
	 3Xb4LeoUs+nKOWAtftmZInLc7ezMeko+KaKl5exkjH9IfdW+VvRt19/zuHsotlJsTvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sy2Uc4gk;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6B5606A331
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6B5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sy2Uc4gk
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so99027465e9.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 12:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069666; x=1796674466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QYL8eFkH1eF21rHj+4DtVy+nOGHduRst7HjiFTTr5JY=;
        b=Sy2Uc4gkrfabA7ZProgmUCLhHDcltw9L00T8DCUQLa7Wv2AAxvnm6ZEHKosHUHmdXn
         UWrFiBM4P/Q/3uSfBPffOeQuPbPi1P+OYtnItBMNrTlCGSTr7fUtXlLiUnXkZINTN8yz
         nJsP2UYvNIfupGjNS7K8W+ppbBxifsiv6XA/Hi95hwG2tQ8T1hV8w/RNPhskCKmSagE4
         abqg9bwxLnWvFKOACGgcuOyPUsvgb9wivCj5KGJ8qUfOLhg84Ozga3R9ibgzevbrPqch
         ByfoEuf0xZzRPNjRgK0VHX/TLouLN2eXnqQuq+owXVdTIOITh2/dVqswfKt9HLbVCAPH
         IkDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069666; x=1796674466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QYL8eFkH1eF21rHj+4DtVy+nOGHduRst7HjiFTTr5JY=;
        b=1yOOWyQBIOOcBRLN05NJ5Amr5PYZQtaAOWUb5MM1nrqq0v5Lk0dX9nHXBuaUWRSJnT
         wnob1I65dBnQ7bmtTojv8kWu4YQmmLoZ9Oi06zx7C79Opa/1p+13Fvll+iOYiVa0RTnu
         E2AdfoqSygkfCOdqRTlmriI7AebKhTxM2V7sW1Iw/jsv80e70/Own/E6RA3C+bRlJHZU
         Qk/ikyqdsv/vG4z7W42t1JFrzrrQDgwQeRpU3tOLjrSgwbzPK2xg7/TFVNONrPIoh3Zd
         uL09RPJRsxeLgwBI/7Q5undlEeia2EOrvGB4XidzwDiKFBSH/tT7uVqg7plAJTG+lrMj
         pqzw==
X-Gm-Message-State: APuU4Z8IvjXARO59FMICATtfIe0mrpXtjH7sAx/2BypYKgrHEJJhOXcI
	WULz/B+CdZJS7woapKETrT1UxV7SM+iQFVGovEC0UE0pXI+oFA2UolqVTRbXszJlj/M=
X-Gm-Gg: AZFdTZcARmiK2LD4mMS1vhGAeZuZG8YLCWL9P69W3KSVV8D5QcEL+xrwmXbnNNEcV5V
	6IaP1nhDFmmx1e+psmfWDttZKzmhq58h822bq/pFRTliOUzbTA8sS3RWlWr60HlQBMMxQbJdYG6
	+9LSgHNF8AOuXT6KH/Kq6J/79qV/AwUQ+mFf6b4ZESWEqo0CkoO96H8MA+PJscy/IY3vgWPFzPJ
	63p1WWY1LUiths+JpPL9bZb8opaF/BElUhLnDDPXE9nIxPV0eXjAhNySBwPmrHBa04Bh0ZOaK7A
	LNxtV+h2kwFeHVa+Y/Sz9F8UCC4Yg9hd2CKryYOwY6rSruk8NGDvSOt4pwTUMVQd3StCgunBJbd
	2bGXonbaVCBthYUMj/x0cQqmPgqV69wiAdlHJJ+y99+qGSK7wGHJmef2Q08ZKyD9oMDOVsiV60i
	pKbVk15C79DT8BDU5b6ikKY1D04oPuUKxWJRCM0ufq9gGbKM+AEjzkkddVJQW6aZZRGP7Ga4e9A
	34oqVQzR9coY05THhcP0PgN9HIU6FUqhM6XCnJ5J8+5Wk16yzrReh4Z35KU7EeIxTSPj07TbTEl
	zPX/PClSy6G2zDJwCo+E5dctyFTYJhUx07x0Px48FylnsoEzmvcFZG5/EvuAfb2eM3Yanj/4plX
	r
X-Received: by 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bb88820bfamr753728175e9.30.1796069665443;
        Mon, 30 Nov 2026 12:14:25 -0800 (PST)
Received: from mtardy-friendly-lvh-runner.europe-west1-c.c.cilium-dev.internal ([2600:1900:4010:1a8::])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm56580425e9.7.2026.11.30.12.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:25 -0800 (PST)
From: Mahe Tardy <mahe.tardy@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	linux-kernel@vger.kernel.org,
	John Fastabend <john.fastabend@gmail.com>,
	Mahe Tardy <mahe.tardy@gmail.com>
Subject: [PATCH bpf-next v2 0/3] bpf: account for local storage map elements memory
Date: Mon, 30 Nov 2026 20:14:01 +0000
Message-ID: <20261130201404.80321-1-mahe.tardy@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

We started using task local storage within Tetragon and realized memlock
omitted the memory used by map entries[^1] which is significant in our
use case, this aims at making the memory usage more accurate.

v2 changes:
- use map->elem_count instead of walking the elements (alexei)

Link to v1: https://lore.kernel.org/bpf/20261126131318.470837-1-mahe.tardy@gmail.com/

[^1]: https://github.com/cilium/tetragon/issues/6139

Mahe Tardy (3):
  bpf: reuse local storage map link and unlink helpers
  bpf: account for local storage map elements memory
  selftests/bpf: test task storage memory accounting

 kernel/bpf/bpf_local_storage.c                | 41 ++++++++-----
 .../bpf/prog_tests/task_local_storage.c       | 61 +++++++++++++++++++
 2 files changed, 87 insertions(+), 15 deletions(-)

--
2.43.0

