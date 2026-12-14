Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283719;
	b=YkghePEmITwb+/o63wwgBWI5frVaaAQGmqW91Pp5fYEkRokMfic1K6QlFks7E63Ft9AI
	 2CLFi3Hu4ieYxLiJ9fXk3eDNkncxhxXUieGFe56o5i+jLsFMggaGsSpNUFS3pb1pMatuF
	 fnkUlg7hnNTR2bZhjxBwqk3vFVNvWzsh/6RgagXU4R2dPK7mYKzWskgrY+/K2O/OtJ0jp
	 qQBQN1Uv9QwvpY8PqX26M7KFdaihwLdwcnLcEfpL9V9HYWbM/HF3ikVTknQ0K1ib/TWt6
	 DjGu/sGzbc8s6nUNOqGCtimCylSunUZBu6bLM/J5T2cpiOW8azV4BsIr4j5iygW+O2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283719;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WvmgVIpn6/u9WK3B2TwvX1U24zs0u7ZIIlK15y0v8VM=;
	b=HCAJLkDv8nr+XyEekF7lwxyF+HjHBcNyvQL0Oa8eflClusunEXvHseonLEBeOiNyXz33
	 payfrHNOlQy/X2t9ajPbNH10S268R35M/qTn/nnWB50V4eYsytv8sLnO4nHqrEzqHXuSS
	 u6HSA9O8+ifJbJFgHzVKJEZ/suudgiChcgt03D9ba672EBAMYraJ8aGEltHmcosV3lD8+
	 O3IAgigMzTKsdb8Y9dEx9MgWA1ugEjR5B7lDb9pAt3N5CZ/Akb+M6NFTfGw7cJ6zaORRP
	 GVxXP0b7yJ4B+//tf1Dh2XoYYHXMdam1hTZX3z2aeBz+6FXXHSy7pixirR+j/64TePw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hKxNSxGx;
	arc=none smtp.remote-ip=95.215.58.241
Received: from mta1.migadu.com (out-241.mta1.migadu.com [95.215.58.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1BC606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hKxNSxGx
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YoaFt5Et/fNcNVJdWDUyY4yuKxV/Mz3XrNV7I4boJ18=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797283715; v=1; x=1797888515;
 b=hKxNSxGxetjzkp4I0ElWPKnS7tf4uT0uodY6K6U5ezs/ZGzhIQ675QF4Gm0k7np1s0gX1xMd
 esSyb07OloTCJqoFixQoBzyQ2wQo06Gbkb/kFp58FAD8yJtXcioXZDe8vjailqwvOzYPkF6HAhO
 9zyywxd5uT5MXMmHEUKBHl5Q=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1248d019a76a623a;
	Mon, 14 Dec 2026 21:28:35 +0000
X-Mizu-Trace-ID: 1248d019a76a623a
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	"Jose E . Marchesi" <jose.marchesi@oracle.com>,
	David Faust <david.faust@oracle.com>
Subject: [PATCH bpf-next 0/2] libbpf: Set map-in-map slots after all maps are created
Date: Mon, 14 Dec 2026 13:28:14 -0800
Message-ID: <20261214212818.2845650-1-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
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

libbpf sets the slots of an outer map right after creating it. When the
inner map comes later in .maps, its fd is still a placeholder and the
kernel rejects it. GCC puts the outer map first, and so does the BPF
static linker when the outer map is in an earlier object.

Patch 1 sets the slots once every map exists. Patch 2 links an outer map
ahead of its inner map, so the bug shows under clang too.

In test_progs-bpf_gcc this fixes 11 tests and 156 sub-tests, with no
regressions (bpf-next b44c1fbc3808).

Vineet Gupta (2):
  libbpf: Set map-in-map slots after all maps are created
  selftests/bpf: Link an outer map ahead of its inner map

 tools/lib/bpf/libbpf.c                        | 21 ++++++++++++++-----
 .../selftests/bpf/prog_tests/linked_maps.c    | 12 ++++++++++-
 .../selftests/bpf/progs/linked_maps1.c        | 13 ++++++++++++
 3 files changed, 40 insertions(+), 6 deletions(-)


base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
-- 
2.53.1-Meta

