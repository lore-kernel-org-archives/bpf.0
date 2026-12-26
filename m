Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295650;
	b=YDJAbwYJ6XiQlUjkcWWwV507K/jgvNx83wvUDou1HQuondRId6GtJU45Y65x8PsTkzIx
	 upGIasorXWshLZI3WUZ5IraX1BJbIZdneXG3AtYz9aVi56ldfkvNeO4d6xf6orqWnOhu7
	 J3milZtvy0+4xBHsDylKuhdvmRhJHzs806jw28/A1O5wWMrusuplfViS4OWgJ17qIlBbN
	 m5UZGxz51b9MKfcojOYa6IDVXV5WN5kphHmEhkq3PlpL34a7EB+wms7q4w0ar6ml1zLFr
	 BQFvPXmDnC2In7UzvDwaj3RSjs+oRIkcdSCkxcMzfLqT3QANWc3VrOLzBsd7SLTWiow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bvzMhuOSl6ehvlxQEGA8tzQo7cmhWNYLRwmeDS6+6ZM=;
	b=yCURU5uSYlvzIoB/b8helq3aJQvjUncirpSQSAJxEDrE1pt3W9zdVSQzILQI1gznXgsy
	 Df4m6VbIbKsD5GX8ZT+dSHml0e7zr+Fu0Ym34/3SrLKE9Fl54uZdBXtLMvPCdHwCjFgPE
	 EvBJ9/SpFNG+nUxbtsvNHJgH77iNEcsO0RDJ2oLw41L8jqXnlOb2/L1aUACIIRYdD3z9A
	 F6C2HmrtTT0bpnx+pP8yoESrzYTzRBQlKD/E6u8x99Ou22Ei7r1QfhCQwYqbMcri5JuAh
	 /arZzux5a17xwSsVJFlJapogi69QzpimhqDWqEx46RlS236SyZ19RKomYihPgvc8yqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqs9f0yC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C1D606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 14:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqs9f0yC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso40331815e9.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 06:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295648; x=1798900448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bvzMhuOSl6ehvlxQEGA8tzQo7cmhWNYLRwmeDS6+6ZM=;
        b=Hqs9f0yCyh1EZUInv9rtEcdWytFWiVmxdwIHGjVnmIN4qtFZB7Iz8J7oZkhh/818Q1
         OjT4mRXfw6k8tMsvHwhunBS9Id1F8NkU6dUbg+AqIrIr7U7T0DmxUtDtl1fHsOoSNr5w
         RMc5ztEutILNfY02Ay7lQj1JAOvzLBCHbH9hD8CLbK+7bJxGc0VcHqLnudVfTEXYQOkJ
         pKNgvqRsdS7VorEiEPAkoU1twCT1HSa4ErkDj81am0AJ3yh+WXkKi8SzSpOu0358jKpu
         s5xadyhhZpU56MAfwMSyNwP2oT5EDLg9o/F3qPR3qmukd8bb7KsubfW+Y/Xhtvyk+bpx
         wQ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295648; x=1798900448;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvzMhuOSl6ehvlxQEGA8tzQo7cmhWNYLRwmeDS6+6ZM=;
        b=fw+F/ca6THeb4oZUPEqfSGlxhPAJwTF9n4DqoXMbz+IpmASrcEaz57u+cjNUzFNph8
         f7ah+wEqp/r0npTiO0KPrDdt+ZTLVIRh7gL1AHnPLdMjQK25y9ZEO+DIPKoMWiuOSQA+
         b65T3WKAndRa/Ayc6QwkSHONtb2nB1WpZZTRAcpTavtn9OL0YLHVbMz5x5WYwH9enh7L
         2W6EEERBdckUAhK6aetvxwC3F2KXe19xq5bSfwXLQUH7to5rV2IKHLoGyDR4cJHVzePj
         TTpRJPSNDRDE2Omadc2hFZgFqEKZjxt550/RQ//4KMLjp2u++/sS1u7OxRxo3H0beFuV
         pjMg==
X-Forwarded-Encrypted: i=1; AL+hErFQmuSJpis28Jm3R/bGpgT51TiE+THQCT42hbHLiyx+umwGLGMVo/TpTwAD0CR96HybQq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjKyV3053+oycBJhpm6BWzDfnD6QbLZvBxvcIXjMLNuiXqHOIi
	E1ILtaojNadTBAvRLseYQXNpDYtrUXo/08Ob85EUkuoOVZWk3lFLioQ9
X-Gm-Gg: AZFdTZew6jAJDgzlT0LoNs5LdONndIldgngoXmXp8rqnI52LxRQxfHmHWUhjJw0yEVn
	y9y44t41IiJjdoVd6NTz7Zmq4vw+HdOgoTLRqUl+mNBR3Ay45/AvkPyRpdI6TXyS2j88FvGb9qs
	7WLdF+0e3I5AKC3Ybwtc17uuaXsyZ3ZWFU1VU0vqo5cb4hhZ0zrmQvlLMSFWi+SjQl9TaYnfF0w
	U6JHH6+dVyVX7QyLKc2GtgjZXh9tXr9T3PyzEOl7PaQcSyKP1ti1XLhzQZcH7J4+vK7v4hRRQmY
	JAXdI7RXBB58ZiaSgXxgeYAGe8pgPDvWn9vgU/FrmZjULjPKndkmdAyvANFbIel+AyGOWe6z7iI
	hL6cJUlggBmsIjkfYNAKtU8pZr7XqNGtG93gJVIoFiFOnO3jRs3kTlSQySt+wMrU+PVBTwnzRv0
	tLwpR81c6mtAXheubDj3fXuD6Wzamj1D3BWj6O9YbeQeeYOrs9WdwbfTlzYi/TsHVVWgeQG+RiX
	Ylvsov18c3aWE6yjIorf0DXH77GaJwu+frwoYFWigmvdum0dBzq3TIE4L+4OjtuMpvQDY050v4t
	rWkdwvX2fqaIp0nVFnqFD2VrEJtxWrYoqQF90w+W9EjGFkgmmKeGxx2mmW3ciDyj1+l0XYg8z7A
	eXj2xOvOuaBpVeOKoQ3xEPDWrcfuQ8N6gY9D6
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr254009605e9.8.1798295648313;
        Sat, 26 Dec 2026 06:34:08 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm49135186f8f.17.2026.12.26.06.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:34:07 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>
Cc: Jordan Rife <jordan@jrife.io>,
	Yonghong Song <yonghong.song@linux.dev>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 0/2] bpf, sockmap: Don't repeat elements in the sockhash iterator
Date: Sat, 26 Dec 2026 14:33:39 +0000
Message-ID: <20261226143342.277184-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

The sockhash iterator starts a bucket again when a read() ends inside that
bucket. User space gets some elements twice, or never reaches the end.

Patch 1 makes the iterator resume from the next key. Patch 2 adds a test.

Jordan Rife described the bug in an RFC that reworks the iterator to hold
the socket lock [1]. This series only fixes how the iterator resumes, so
that the fix can be backported.

[1] https://lore.kernel.org/bpf/20250909170011.239356-3-jordan@jrife.io/

Aaron Lloyd (2):
  bpf, sockmap: Fix sockhash iterator resuming inside a bucket
  selftests/bpf: Test resuming the sockhash iterator inside a bucket

 net/core/sock_map.c                           | 22 +++++-
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 70 +++++++++++++++++++
 .../selftests/bpf/progs/bpf_iter_sockmap.c    | 10 +++
 3 files changed, 100 insertions(+), 2 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

