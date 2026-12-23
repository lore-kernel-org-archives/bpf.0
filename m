Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038321;
	b=5OzouhkV/CtXSAis+abxMVBsse6K1xr2vSAGrFWTa3hmVhpLPlwXTf2qePx+qvddM4k7
	 cPm80TGtzfCokoOs799kyBLCHBNPV5hJ1v6j++WsEUWZD71FHqw3navDUzYSNpXVsuVvl
	 M0nHCjGJdFSb1n7NoKr+ffN9ET6iHd+HzxnFtaWxR+VqPActhGQjbnjbMGHf+7DwSISQp
	 utVrU0yjTdzxB6NqfnRDiL/4hY6T4hxkDKf6WV06lHg3H4qIDabrRrmDmewWRNWAWufu9
	 IrYyb6uYUGoa7/jk/f9uuDUBafp6RvE1fEVvM/9x3gIxpa3SCjx+umm+fwSX1BvVnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038321;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tSqJdk+WpRtvaf5cgYsgg9nHiAw2muMHoenSOB1/dhk=;
	b=5dY+bId9i1iAifeDYCkDPi1R05J6tcpyxv6pyO6Qf4W63djWwJeIzGLlJmySSZIFhj79
	 294zQLpAXyBMFAcvJTu/5EBuuYHdxYZOIRF4V4ve0L3IBBVn4bjEhAtawzS2kbEZ/fOWu
	 CpgRSDubIOuPTbaEq48kMlvwJ1CsTQ0u1AuLkeWK3le4L0a2tUZLwo2vyNsMdNbLJfKXp
	 EP4k4XyHRleFmmRgVIep2mJx2sx6/jDrAZtaqMqpGOKdp5fvlcXfefXnefCAAC6AE9CNO
	 snqi+rvd0xQKjez5N1Lu8m2K0E9kklzXhuBmwWfLZKyhl+Pzye2SVz5x4Sj1VbxULzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=jShnPl+8;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33A9606A31F;
	Wed, 23 Dec 2026 15:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=jShnPl+8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=tSqJdk+WpRtvaf5cgYsgg9nHiAw2muMHoenSOB1/dhk=;
	t=1798038320; x=2113398320; b=jShnPl+88ZkvSRGErKWfNYBwTO+t/Ww1gb4CZ5o6Pa8oWxg
	jLMSsygRA95bGQJ/l9phAMcTKvohXdJJ6ha9dPFSijMTbwO67uCQelVo5U4EvjSVWyCbrFfzQDUaU
	AYz0SI5oPuxREs2w/f/LtCpuEGwZCXyjbt870Rz/S30uVAEe4RGp6P+SpWHYzsJonMRgpePSr7Zft
	25g+bjXsMrhP0nvfSdWqRKQCnGA9ulS4jsuDhH/izCBfPZZR4/Ot3dx7+O9ciwGVGhUkP2ctcRkVA
	1pXWa14FQywmnPJB1koLf/nQuPluM1euF/ZGpz8GOjwayrfw8amcGXDnEp54DGWg==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xgNty-00000009WEN-0E1r;
	Wed, 23 Dec 2026 16:05:15 +0100
From: Changwoo Min <changwoo@igalia.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	changwoo@igalia.com,
	kernel-dev@igalia.com
Subject: [PATCH bpf-next v4 0/3] selftests/bpf: libarena: Add ordered-walk and lockless-peek support to the rbtree
Date: Thu, 24 Dec 2026 00:05:03 +0900
Message-ID: <20261223150506.447388-1-changwoo@igalia.com>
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

A sched_ext scheduler can build a task queue on libarena's rbtree, keyed
by vtime, in place of a vtime-ordered DSQ. Such a queue needs three things
the tree lacks. This series adds them:

- Serve equal keys in insertion order, as vtime-ordered DSQs do (1/3).
- Add rb_next(), so that a consumer can walk past tasks it cannot run
  in key order (2/3).
- Cache the leftmost node and the node count, so that other CPUs can
  peek at the head and the length without the writer's lock, like
  scx_bpf_dsq_peek() and scx_bpf_dsq_nr_queued(). Add rb_init() and
  rb_fini() for a tree embedded in another object (3/3).

Each patch adds selftests, which run with:

  $> ./test_progs -t 'libarena/test_rbtree*'

Changes in v4:
- Rebase on bpf-next. No code changes.

Changes in v3:
- Make the lockless readers static inline. A plain static function in
  a header fails -Wunused-function under -Werror in a file that does
  not call it (bot+bpf-ci, 3/3).

Changes in v2:
- Drop the comment on the insert helper and keep the name
  rbnode_least_upper_bound() (Emil, 1/3).
- Move rb_next() before the caching patch and into rbtree.bpf.c with the
  other traversal functions (Alexei, Emil, 2/3).
- Hand the head to its successor at the top of rb_node_remove(), before
  an RB_ALLOC tree frees the node, so that a lockless reader never sees a
  freed head. This drops the wrapper, was_first and the rename to
  rbnode_remove() (Alexei, 3/3).
- Drop the cache line alignment of the lockless fields, which showed no
  measurable benefit (Alexei, 3/3).
- Rename the lockless readers to rb_first_lockless(),
  rb_first_key_lockless() and rb_nr_nodes_lockless(), and document that
  a caller that dereferences the head must keep the node valid itself
  (Emil, 3/3).
- Drop __always_inline from static functions (Emil, 3/3).
- Add Reviewed-by tags from Alexei and Emil.
- Rebase on bpf-next.

v3: https://lore.kernel.org/bpf/20261111100951.230730-1-changwoo@igalia.com/
v2: https://lore.kernel.org/bpf/20261111073416.203153-1-changwoo@igalia.com/
v1: https://lore.kernel.org/bpf/20261028060046.549097-1-changwoo@igalia.com/

Changwoo Min (3):
  selftests/bpf: libarena: Order equal rbtree keys FIFO
  selftests/bpf: libarena: Add rb_next()
  selftests/bpf: libarena: Cache the rbtree's leftmost node and count

 .../bpf/libarena/include/libarena/rbtree.h    |  57 +++-
 .../bpf/libarena/selftests/test_rbtree.bpf.c  | 303 ++++++++++++++++++
 .../selftests/bpf/libarena/src/rbtree.bpf.c   | 120 +++++--
 3 files changed, 457 insertions(+), 23 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

