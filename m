Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444112;
	b=flK0RIwKCpj7sOhq+9Ts1XPnG8s0TFIjxRDWtUGdWGl1ZNLZldkHzPwYw+cFwSWIyZRE
	 co1/JOgteXGo86vNFy2E1Zv4W9Awa2y49AfpDhxmEAuDP8Noz3Aa9rvN2JO56xyIeUD+O
	 n3nY2B8xsypnS2yNPVuHe1WWqCkKZnUhWaeFtfgahOUM74vOgtwuvOq+MejXCZelBfKnf
	 OQa6DjfjpGb6XzWyaxpwM3ULdUePKcqsJY15oFcG5pvGssfmYPzGyKrZNmPQe5W/7+tve
	 ppaoIa3gOzrTlO5mf0PgxpoTvJat51iTl4czqvd89t55cPO7xgNhkoQBhdzasNMqp7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444112;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=kV04ebAqQDf492LEluEptYXGevnJM3qgftikw2Dxp5s=;
	b=QCA/H7gJvDSNmuzK61ynEQX3+e+/aKZqs8wWegeiN+WqXM1pkToVu/N992ibZ14aXE90
	 80oGc4dr8K1qGwSFhRoChzIHSoL++64h+tsk75afTlA9znLAs0bkH8cdGSCn6wwI84QjJ
	 VJuGNkn0em9j+rTDyshTJcld36T9wWYH1cKbvusaKUAquIv27s8IHbDTFezGrg3y+43S7
	 06LUoAAbh5usmpwatQrLGMv2rsLSttHeE/iwOMcHCIQy6IuSDKlpHfoJO53ZyG89mAUW/
	 Pq3T0v/Wim4YHDf78StTXlEwA1S6P4NusbhsglVoG1GXtsujdeRojDSto1fRjem1fHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mh0KkLSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8195606A689;
	Sat,  5 Dec 2026 04:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mh0KkLSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1D1A1F00936;
	Sat,  5 Dec 2026 04:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444112;
	bh=kV04ebAqQDf492LEluEptYXGevnJM3qgftikw2Dxp5s=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mh0KkLSx50vLUjK888V6Ca8V65eSp4SaCFl2NY+rrXCU3lQL49McW2osTSl4/Ntnf
	 chsU43Se6NU0w9hsMePNCeUyePFxGb/YkdUC3l2aeV0pws3qeZv0ihaGjdYFVP60sj
	 3ta75FEuEM+e9o39rRQX+rbac5LUHOPxv0LNJGMdQy+rzzgKmPSmFzXNi1FuJsQjDm
	 VeepGVCInU0kEuwQ1BHazxkgdc5X1002mFElgokmDJD/a0VkqcuJTuot0DhGUoYk2e
	 UGZ6oDyb2+TsM3M6Q7IqG5Lqz0jrmJHL5qnnOhgTg4/LwNRAg8Cb9T4mXq2MpcoCUF
	 pDcdlZ6EH0AJQ==
Content-Type: multipart/mixed; boundary="===============7297389324384848130=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <15fcad9eccb0b9759966c06ed0fa86761ee12394343897f5a94122355dbfaf90@mail.kernel.org>
In-Reply-To: <20261205033951.1811578-2-hanchuanhua802@gmail.com>
References: <20261205033951.1811578-2-hanchuanhua802@gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
From: bot+bpf-ci@kernel.org
To: hanchuanhua802@gmail.com,surenb@google.com,ljs@kernel.org,liam@infradead.org,akpm@linux-foundation.org,yonghong.song@linux.dev,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: hanchuanhua@xiaomi.com,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,david@kernel.org,jannh@google.com,martin.lau@linux.dev,song@kernel.org,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,baohua@kernel.org,linux-mm@kvack.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:15:09 +0000 (UTC)

--===============7297389324384848130==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/mmap_lock: add try_lock_next_vma()

TL;DR: The changelog relies on commit 44926897b6c2 (mmdrop_async in
vma_start_read()), which the tree may lack. If so, __mmdrop() could run inside
the caller's RCU section, taking pgd_lock on x86; no worse than today.

>     mm/mmap_lock: add try_lock_next_vma()
>
>     lock_next_vma() iterates VMAs under RCU and read-locks each, falling
>     back to mmap_lock when a VMA cannot be locked or the tree may have
>     changed under the iterator, so that no VMA is missed. Some callers
>     cannot take mmap_lock, or would rather skip a VMA than wait for it:
>     the BPF task_vma iterator can run in contexts that cannot sleep, and
>     open-codes such a loop on top of lock_vma_under_rcu().
>     Add try_lock_next_vma(), a variant of lock_next_vma() that never takes
>     mmap_lock. It continues a VMA iterator up to an end address, and
>     skips a VMA whose lock cannot be taken. A VMA being modified
>     concurrently may therefore be missed.
>     It read-locks the VMA found by the iterator directly with
>     vma_start_read(), instead of looking it up again from the root of the
>     tree, as lock_vma_under_rcu() does. vma_start_read() leaves the RCU
>     read side critical section on failure, so take a nested one around it,
>     and the caller's stays held. If the VMA has been reused by another mm,
>     vma_start_read() drops that mm with mmdrop_async() since
>     commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
>     vma_start_read()"), so its failure path no longer runs __mmdrop() and
>     takes no lock such as pgd_lock. try_lock_next_vma() can therefore be
>     called in the caller's RCU read side critical section, in which the
>     iterator stays valid across calls.

The changelog says that vma_start_read() drops the other mm with
mmdrop_async() since commit 44926897b6c2, so that its failure path no
longer runs __mmdrop() or takes pgd_lock.

Is that commit in the tree this series applies to?  It is not an ancestor of
this patch or of the end of the series, and the failure path of
vma_start_read() still reads:

	/* __mmdrop() is a heavy operation, do it after dropping RCU lock. */
	rcu_read_unlock();
	mmgrab(other_mm);
	vma_refcount_put(vma);
	mmdrop(other_mm);

If the VMA found by vma_find() was freed and reused by another mm, can this
call chain still run on x86?

try_lock_next_vma() -> vma_start_read() -> mmdrop(other_mm) -> __mmdrop()
-> mm_free_pgd() -> pgd_free() -> pgd_dtor() -> spin_lock(&pgd_lock)

With the nested rcu_read_lock() in try_lock_next_vma(), that __mmdrop()
would then run inside the caller's RCU read side critical section, which
the comment above was written to avoid.

This doesn't look worse than what bpf_iter_task_vma_find_next() does today
through lock_vma_under_rcu(), but the changelog describes behavior the base
tree does not have, and no later patch in the series adds it.

Should the cover letter or changelog state that the series depends on
44926897b6c2, or should the series wait until that commit is in the target
tree?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47475600323
--===============7297389324384848130==--
