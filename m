Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797202916;
	b=VBBqko8CWxUx1NY/7FjRcJB6dkgU3Vfd5N2Cfcuncar5zRWUJ3xxzSgBY5E0wKm8WDqo
	 RIbcTZ4PN62CL4Kzpu0Ny9xg58TZfXHeoOTz1uUYOJLF8OHQpj73H9PrFzP476y5PE2To
	 d1NLp+bRSuAiRLUh+CBmhSfPCJUdF9l7y2KXalQ07EODj4mAF6ab0+YHj9fVwUcK5DGrx
	 vM3+GQ1VZEU87mmsLV6zkZA/d6pJvHGOwzOfhWQWIXIeTvFY7Cr5TJo0cxLpUQdy7m9pH
	 0u27H9MjXLtVZhoF61IFVxJQu7njNWVqGNq5CqwtPVdUJI+76WjYzR/q8/5dIWpQtSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202916;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nMnejdi1kW5s/joGsFTE+57cH6ESchSraNPZR9fbDWU=;
	b=VllZeMo4JK3w760ZmyPxWgN4lRui1umrya9oomzn2rp1NNRKMrx3anQqusATu3S50UhW
	 C9zEX1NCpg5Jo/fLy0sdn/ZvS7fDKTwmC2uKyZnxcSRjJWM4dMEZxitnh/t3wFLumpz9D
	 k9gIkPvaa0UnnID9jHsZsgyQcX6XvXlzWRBvSJ07VLhedyjzC8jHJXnztMR6JON4Iz88x
	 fu+RZU5FcS+xPfS86pWzXiJEwjksVdKA/25unO4htTa/j0W+JhQjgxHs2yleL+goWzYwO
	 7EPVjU7nFlzTVx9M/j2CRWxfKw8aoYIFfEHYQNBKkOCxbuPFPq31sXIyT+i11r1+ktQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4yTBj+t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ECD606A31D;
	Sun, 13 Dec 2026 23:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4yTBj+t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202916;
	b=uTJcaqbsp9beGVgvyGCjIBBzzCBBoFW6oxTCe+zNtzsGp5DTjLeR+NUdl+ptVijPZPm3
	 1IvnuhZ3W3Wc4laKMjlQ+J0hxPvJY5mjDZa0p2rNGLaeYDy0kSyjKfmWjaw1AY3gHHHLK
	 qpHvGjSBYhU0TogeL4mLOYD35XErwhGPHf2tKs0bkat26S5XJ0vtku4H6qWGebXt8g0IJ
	 TR9uFx2XWBk+cnzwdMD0wWGb8mH+5XX9IRExFfN8npZWuqRM+zktc62aNJr4JN9MV80Jl
	 FMWWVmlD/IDBXlWHNLz17NzKvKWJ5r103mCio6Zt50JPJganF9cp2fE1/EGIePXJmHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202916;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nMnejdi1kW5s/joGsFTE+57cH6ESchSraNPZR9fbDWU=;
	b=x3SIWHB7wjF82tzW/jiP1pqni/pHNoGV36Gkq0r9Ylab1IDGRUxLiLhAFleNj2SX8TG/
	 Z9fWjU1GqAgrIYhN5oLLvoErswD/RAvTYznwb+9LuaDdykXlr84sZEgzW0HxHxf5pE3bz
	 7U69lFKohjVdQ6Y6pG6JpRqFat2ZrrkShZysmKbXg6129Ah3cEEFQGr+edT3YMXbUIh4L
	 z+aPvz5F0XQPDJtpkrdPWYysA/55QyiKEcBJgvTv1Cyp8ZJAC2mWOf/bIs1VAyFsTnyxc
	 8JkUu3ceRyeGOee+rSMlfxWV5SbbvZJXayixFXcbH6Sc6ZqwGTaGcxghVLxNQrcvU1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7C011F01562;
	Sun, 13 Dec 2026 23:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202916;
	bh=nMnejdi1kW5s/joGsFTE+57cH6ESchSraNPZR9fbDWU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=G4yTBj+tmaNz44kdWm9mqNSK/i4jnl/eXLYVyvzpfmYfPPupCys2Gw4syknaX+A14
	 qbS1T51ElukZlskSQmrhC9x0JdEcnv6098BJ3UYGUXPjcIpswX1iP/gE0FD2U2OsQ8
	 QulJyoz/xvCdB2ykyTE582zKi3TGxCLZAOJ1mU1XItqvIy4q22oLb96XbJVD1dP92M
	 utZcQc/1NZIB8jZzNLolDKXKI5TjbeTHInok+5sCsk4MgqOkw88W5OeVeIfqcaAT94
	 UapROFG6eio8whscaEniSazM17STNJlwYIJcfcZFH5CqQlEkpKZOqJf1kAEBseY1MU
	 Z75gyXl+fHH+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6481B53757;
	Sun, 13 Dec 2026 23:01:55 +0000 (UTC)
From: Enzo Venturi via B4 Relay <devnull+rx.enzoventuri.com@kernel.org>
Subject: [PATCH 0/4] kasan: share shadow pages for sparse vmalloc areas
Date: Sun, 13 Dec 2026 17:59:47 -0500
Message-Id: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrB0wCVTpVcTFxIw6LUTJ+FMQ7
 960Lr/FeycoJ2GFZ3FC4l1U5phhygL6ieLIKCEbbGUfxhqHb1KKqAslZdSJwnygrw0NwXHjGgu
 5XBIP8vlf2+62bv7F/fpbwXV9AVd232l3AAAA
X-Change-ID: 20261213-kasan-sparse-shadow-b71afd3e8382
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
 Alexander Potapenko <glider@google.com>, 
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
 Randy Dunlap <rdunlap@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Enzo Venturi <rx@enzoventuri.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3324; i=rx@enzoventuri.com;
 h=from:subject:message-id;
 bh=zKkuc1QwpxJjUbxDIkkhff7XXFxohHN9ofAOrNzJupE=;
 b=owGbwMvMwCUWa2A3rdeuehnjabUkhmx55ckbEusZ8+Pzf5xhzfJLyWFce1z5H5fn92W2GZcVv
 56IOMbbMZGFQYyLwVJMkeXz90Vus//kT+pteaQEM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RgxcnAIw1TeaGRlePp+0+56gdq3n1rb3Xz+5ySxnlRY/0WWTLZgbm12ybeVLRoaDcy4siNA
 /udvtQtkfLh7rHepn1lQ6rk3LfCLHq7v4xhwmAA==
X-Developer-Key: i=rx@enzoventuri.com; a=openpgp;
 fpr=6610CDB0C745DECA18C5BECAD65DC95183336518
X-Endpoint-Received: by B4 Relay for rx@enzoventuri.com/default with
 auth_id=1866
X-Original-From: Enzo Venturi <rx@enzoventuri.com>
Reply-To: rx@enzoventuri.com

VM_SPARSE (e6f798225a31) decoupled virtual address reservations from
physical data backing. Generic KASAN, however, still allocates shadow
for the entire reservation. For BPF arenas, this amounts to roughly
512 MiB of physical shadow per arena, even when empty. The resulting
memory pressure has required serializing arena selftests.

Share a single reservation-private shadow page across the interior of
eligible sparse vmalloc areas, retaining ordinary writable shadow at
the boundaries. Update the shared page in place during activation and
removal, preserving poisoning without replacing PTEs or adding data
TLB flushes.

Externally backed sparse areas must not require independent interior
shadow updates. Existing callers in BPF and s390 fit this restriction.
Areas requiring per-subrange shadow updates, including VM_SPARSE |
VM_ALLOC, retain ordinary shadow.

No new public vmalloc flags or changes to existing callers are needed.

Measured on x86-64 KVM (4 vCPUs, 4 KiB pages, Generic KASAN INLINE):

    Metric                         Upstream       Patched

    Leaf shadow per arena          512.1 MiB      8 KiB
    Shadow page tables             1 MiB          1 MiB
    Data page tables               8 MiB          8 MiB
    sizeof(struct vmap_area)       72 B           72 B

    16 arenas in 1.5 GiB guest     OOM            16/16
    Arena creation (p50)           85.35 ms       23.47 ms

    BPF allocation (p50)
      bpf_alloc_cold               4.86 us        5.02 us
      bpf_alloc_warm               3.62 us        3.54 us
      bpf_alloc_sparse_512         4.94 us        4.88 us
      bpf_alloc_dense_512          3.59 us        3.32 us

    test_vmalloc (1M iterations)
      fix_size_alloc_test          7.01-7.36 s    7.19-7.37 s
      full_fit_alloc_test          7.71-7.93 s    7.66-7.80 s

The patched guest retains about 1 GiB of free memory after creating
16 arenas.

Tested on x86-64 KVM with KASAN KUnit (lockdep enabled), BPF arena
selftests, lib/test_vmalloc.ko, and allocation fault injection.
Build-tested on x86-64, arm64, riscv, s390, arm and UML.

Non-x86 runtime testing, sparse and smatch remain outstanding.

Parts of the implementation, tests and validation scripts were drafted
with an AI coding assistant and verified locally.

---
Enzo Venturi (4):
      kasan: support shared vmalloc shadow pages
      mm/vmalloc: use shared shadow for sparse areas
      kasan: test shared vmalloc shadow
      selftests/bpf: test arenas with shared KASAN shadow

 Documentation/dev-tools/kasan.rst                  |  19 +
 include/linux/kasan.h                              |  66 ++++
 include/linux/vmalloc.h                            |  15 +-
 mm/kasan/kasan_test_c.c                            | 424 +++++++++++++++++++++
 mm/kasan/shadow.c                                  | 262 ++++++++++++-
 mm/vmalloc.c                                       |  61 ++-
 .../selftests/bpf/prog_tests/arena_shadow.c        | 118 ++++++
 tools/testing/selftests/bpf/progs/arena_shadow.c   |  66 ++++
 8 files changed, 1019 insertions(+), 12 deletions(-)
---
base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
change-id: 20261213-kasan-sparse-shadow-b71afd3e8382

Best regards,
--  
Enzo Venturi <rx@enzoventuri.com>


