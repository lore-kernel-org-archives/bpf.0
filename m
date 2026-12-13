Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205246;
	b=qj8WgLC23+mEjF616esAm27LnXpFPGge4AG9F0kqTyA/Cnzl4ox7sWEH65AErFWGJCSe
	 jcbS9nYqP0R+WHES9YIXz3lP2kF26N4JmWuL+X7kAc+ZQR/sMod9I1JltdpkHUSsp+Thk
	 dcHP2bo2XZk31NMwJMqU/8gTmKIx8VWlMkaiO2TLUpo8jn8WAexMHL9YfbgDXegsrv+T6
	 GTLyAd+zAxk7IIOMKBRX+wjiCN8l2Cmecs3CLX9CeSufgIqofWZFQTfDHSMdsHFPyKZt0
	 wLhhR9SOnTJgWtKcB3yMy1UkVLgYQ+KYNe0IDFSj1uV/4beCTnTlM3VfmTBdk0zTCOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205246;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Qbv2tfW1G9WiBS3azGjNn7ryZAKW/t6KF78B5Rig4P4=;
	b=gIJKRkmRaLT1nbjz+HDQcrYk4hsfxuutyGgvMURW7mFzw3Ax050x/yPI2IlAoiMd/HaS
	 h+0p/3SHFm4Yg1hN3vARfmelXiOOi67rQNbrYOV/Ft1/CnYP7EnDRk4ohkUQ3OJvpXEIF
	 uqnJFNjgU6m5zgdrhtU1pBUo1zbWP8UJ2zW5IHzT5n5a/u/sNQlKtwW+pYOFlKBlQRsuy
	 xlVbpc7SWIMhi/JlF9OVedsPf6HI8PLS7XzU9le8KwpzZL6lPEvXif8LWWDct14Rt2ZIF
	 Cc+5TK9XjLqUQuzLg+/97jB2d4/CODPxfqqLVbNKtJs//cTkweFIYaEX9SdVHvblngg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftgTKaSW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75132606A327;
	Sun, 13 Dec 2026 23:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftgTKaSW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080701F00936;
	Sun, 13 Dec 2026 23:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205246;
	bh=Qbv2tfW1G9WiBS3azGjNn7ryZAKW/t6KF78B5Rig4P4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ftgTKaSW7S8FKjHoyV29vYG4kuSonB2s1L1Cp2jyYKKwCRykwPQ0tIo2WDLDNrP+V
	 wM9WMngih4ztEb+/Cg5R3uOMOQA85BeCGM46hdhYQg85JqRUHMEfMCJkqP2aTKmEjS
	 ODu+VbsSntdmHhqW3IEZhAgHvUHfCkonGaj6cXeZvgo26/6XtXGU9uHKiTnj9JJ+H7
	 rMXeUh66cbDge6C6LVy4KU/dQS7cLdTu3KsxDK7NcWsgL04JXQZm5/m40JgJV+NxMH
	 qWlTTTl+WBLbn+nMXuXxIIZBHxqR63Eo3Nr6GvBjHmi/k2MAQXME9ywD8yDudoD0Uz
	 +/lpilmqE5u2w==
Content-Type: multipart/mixed; boundary="===============3774244116261275541=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <d22d01bdbc84621ad44b3099e986ab8b7073c8a5bab5998ad089c6862fdd5190@mail.kernel.org>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-3-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-3-9d0de5194925@enzoventuri.com>
Subject: Re: [PATCH 3/4] kasan: test shared vmalloc shadow
From: bot+bpf-ci@kernel.org
To: rx@enzoventuri.com,ryabinin.a.a@gmail.com,glider@google.com,andreyknvl@gmail.com,dvyukov@google.com,vincenzo.frascino@arm.com,akpm@linux-foundation.org,corbet@lwn.net,rdunlap@infradead.org,urezki@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org
Cc: kasan-dev@googlegroups.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,rx@enzoventuri.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 23:40:42 +0000 (UTC)

--===============3774244116261275541==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> kasan: test shared vmalloc shadow

TL;DR: Commit message only: the body is one long nine-line sentence and should
be split. It should also say the KUnit tests compile out (unreported) when
KASAN KUnit is built as a module, and explain the direct poison call and page
pins.

> kasan: test shared vmalloc shadow
>
> Add KUnit tests under Generic KASAN with CONFIG_KASAN_VMALLOC covering
> shared shadow backing for eligible VM_SPARSE reservations: layout and
> fallbacks (VM_SPARSE | VM_ALLOC retaining distinct writable shadow,
> empty-interior fallback, partial-granule tail redzones, guard pages, and
> VM_NO_GUARD), cross-reservation isolation and local/remote CPU poisoning
> while reservations remain live, neighbor survival across teardown and
> purge, and mapping/owner reference release verified via explicit page
> pins after vm_unmap_aliases() without post-free shadow accesses or VA
> reuse assumptions.
>
> Signed-off-by: Enzo Venturi <rx@enzoventuri.com>

this isn't a bug, but the body is a single nine-line sentence with nested
parentheticals.  Could it be split into a few short sentences?

The tests are also only built under:

  #if !defined(MODULE) && defined(CONFIG_KASAN_GENERIC) && \
      defined(CONFIG_KASAN_VMALLOC) && !defined(CONFIG_UML)

so with CONFIG_KASAN_KUNIT_TEST=m they are compiled out without being
reported as skipped.  Could the changelog mention that these cases only
build when the KASAN KUnit test is built in, because the vmalloc sparse
helpers are not exported?

Could it also say why the poisoning test calls kasan_poison_vmalloc_shared()
directly on a live reservation, and why page pins are used instead of
inspecting shadow after free?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49177752880
--===============3774244116261275541==--
