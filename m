Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460595;
	b=JR5ShzTAiudhhIBMhGa2rLzGhsr0i9FGViWqlQmRQi/VYgujhbSdZfGa5UguIKUt+lsP
	 tfQvQeBclAuCIr/6Vp3cqb5jf0YT2iYGCKN8RMIL4BVJCd+esAq7v7zLt64XZyogasN1P
	 swo9zqg7wA/ESw0Hldx8CJiDQAeQkGxp6oLMcNXzHM7NT5pooF3HzNMXK4wrTaqGHVNfu
	 erxIbJam0H+pKhu+W0H2qqWKnoBmqRnylQrxGNhvhUZQhrHSynxAUAXNF2pEZNcTjiNW0
	 zr8zzgalpM0kWX6U94MlT1lwVIKHs7aRzvVb0kXLezeWbMuY1/trMoRQXDrAsQMvKKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460595;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w24vnSUnMMheX0gx5lJYaASh2srVK4w/y3Zc3OFMnBc=;
	b=Sx4QGfC58ubBc21seUzPKfQpl0v5rAIQP06IQtLlTX1GP7uaO1v7F+KUHJibtKd98gT5
	 QzcWrRFUdgiFl10eYZ/AGwr8jOQS6Ix3IZz/Ts7LAQRQFMoia7RsDvX3iuIt5H19Wcbce
	 VjlcWO8tvcVEFQaN5i+PQb7+dp0sTsGLGOcYHujqtqeUX+1s4aRI13JAvNQFojV2KJruT
	 XfgIWm+3AEpU7rEvKip2fw6yLUYh2PTVOzcYGHy6rnrj9XippVN6bxxhVNMd9E/xyUYGm
	 JCfbJlz+bCwiIWPM9sOAFUl/Pka38y1v18w8oEuAr2sPTYC91OAf/6Wm4IJWX8FVJZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="KR+1hcJ/";
	arc=none smtp.remote-ip=95.215.58.105
Received: from mta1.migadu.com (out-105.mta1.migadu.com [95.215.58.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE87606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KR+1hcJ/
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pfCNSk4FvgvxzXg2fOH/cTUkK7tchf+YXrdEOI2QLcU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797460592; v=1; x=1798065392;
 b=KR+1hcJ/rGzGbl0NZvfkzP3r1s31lXcTGUL6M6BmQBV6vP68AFFx3NwAyfT8ECTFvSKhfDc7
 OYhFIVcDsfIezPBwQGOh31dEoKLdNhbXb6ZyMBsOyqELNQYM3yftT1ssytKjVP0CjUHn0yYq0N8
 Au6DMlRjPK5lKIScGaD8w0aY=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d23cf18888cedce4;
	Wed, 16 Dec 2026 22:36:32 +0000
X-Mizu-Trace-ID: d23cf18888cedce4
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	andrey.grodzovsky@crowdstrike.com,
	jemarch@gnu.org,
	david.faust@oss.qualcomm.com,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next v2 0/3] libbpf: Set map-in-map slots after all maps are created
Date: Wed, 16 Dec 2026 14:36:20 -0800
Message-ID: <20261216223623.1795514-1-vineet.gupta@linux.dev>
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

Patch 1 creates the outer maps with static slots after all other maps.
Patch 2 gives a clear error for a slot that holds a map not created.
Patch 3 links an outer map ahead of its inner map, so the bug shows
under clang too.

In test_progs-bpf_gcc this fixes 11 tests and 156 sub-tests, with no
regressions (bpf-next b44c1fbc3808).

Changes in v2:
- Patch 1: create the outer maps with static slots in a second round,
  rather than set all slots in a second pass, so an outer map still has
  its slots before it is auto-pinned (Sashiko). Add Fixes.
- Patch 2: new, as suggested by Andrey.
- Patch 3: check that the outer map comes first (Andrey).
- Link to v1: https://lore.kernel.org/bpf/20261214212818.2845650-1-vineet.gupta@linux.dev/

Andrey posted a similar fix as part of his manual map creation series
[1], and will rebase that series on this one.

[1] https://lore.kernel.org/bpf/20261208212621.1900721-4-andrey.grodzovsky@crowdstrike.com/

Vineet Gupta (3):
  libbpf: Set map-in-map slots after all maps are created
  libbpf: Reject a map-in-map slot that holds a map not created
  selftests/bpf: Link an outer map ahead of its inner map

 tools/lib/bpf/libbpf.c                        | 42 ++++++++++++++++---
 .../selftests/bpf/prog_tests/linked_maps.c    | 19 ++++++++-
 .../selftests/bpf/progs/linked_maps1.c        | 13 ++++++
 3 files changed, 68 insertions(+), 6 deletions(-)


base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
-- 
2.53.1-Meta

