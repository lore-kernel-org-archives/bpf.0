Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524316;
	b=HEMFHtzsUndPYBVogHfwNF8qr71FHZFpRzh5qiVdGRgtx9rR9DzFZo8SBJk9+mEP0eao
	 5BcPlNlGnkCUo5mhCeOuw0jO6j8igCB7shR/l14NFpLMe3WQo853kp7ujIXWMcsFFyNqs
	 5wHdQVTktZpdkSKBtD/U8zAC6z1CkOxi1HJwxG5Zb2y1wRVOs84UdyHRc1wdonw6EoG7A
	 Kur3wUs41aGtvq3JUOW5MqbAnm4DeeOrMTZ9//FWJMB2E3ig/pxYI38tiDg4Rs4Wh/LYR
	 uic714n1iYdryYFe2yeC4oc1YTIEZwhxaA1Gt9oTEV034hWu01yH2KnBVayrO5DDiFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wwq5QqBaAv3sMq0z0bsuJHVsoC+7Cu9vTtDOO1WIQAw=;
	b=F7db9R2ZaY/8KgEv0pdbqjmbCRgnrc1eieADbWtkoKCFuJh19+5yNrDsoWWVhRu+qdYY
	 O7Ke0Jh76CF8ZrWx4LfoIH5pqbpmkHk9EkTS4uCaSYuDUugzUdnOfIDMwByJgNwWjQZyp
	 7iOzNJbZxg/BJYGBJsQ0wUJWoljqsmxRvAOyic1ywPkhbzMi5GzUvPmFVUOuYfxI+W6Yb
	 dxMUY/dY3iALLJj9wSw3hZSacziSynIlUKyyl1aEG6sFHxgYPFSnQaLaE1epDrYxagwOr
	 6nids3R+NZ2PQi60agG2eTQvdiT5K+xYDktZESzEX1X3q/TTdeIV1Spc1th9Hbjt+Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNEwPhEC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B766F606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 16:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNEwPhEC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1A51F000D9;
	Thu, 17 Dec 2026 16:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524316;
	bh=Wwq5QqBaAv3sMq0z0bsuJHVsoC+7Cu9vTtDOO1WIQAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LNEwPhEChpgZVjcOX6eL43scXzJrjjA9e9vp4pdr1uOY7lScw9FqioHRQFMo82j/v
	 A7veqVaLrBq6x3byjYeHsRn+3c9eHhjoaXVooKcJiQAAmAG6quHYyejxjxn3ym0om3
	 qaR1xk7mG0CQ8WRkLXkpzaUHIJqyiTAAeEipJlYwI0Wqvq9xHMxXJaopZLzCfu88Jn
	 g+r5vEs0bYElrM32SoWWc7hCCNeY0/5MdgH21kRuYc8txw/9E5HrxbP8OW1zhbRSgG
	 N92C4BKVZ8JLpYm8cGfxEF7b433GcgIosatOn9qSgK9CD0vhWpkg4xyaytFH/yNjaV
	 +ojdXYO/hUouQ==
Message-ID: <sashiko-outbox-275634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] mm/vma: add trylock_next_vma() for iterating
 without mmap_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suren Baghdasaryan" <surenb@google.com>, akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, "Chuanhua
 Han" <hanchuanhua@xiaomi.com>
In-Reply-To: <20261217155756.3506853-5-surenb@google.com>
References: <20261217155756.3506853-1-surenb@google.com>
 <20261217155756.3506853-5-surenb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:18:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: trylock_next_vma() may return -EBUSY with stale last_end
  <=3D from_addr
--

commit 57d5d65c05fb4fb94b44790e3af0ced110582556
Author: Suren Baghdasaryan <surenb@google.com>

mm/vma: add trylock_next_vma() for iterating without mmap_lock

This commit splits trylock_next_vma() out of lock_next_vma() so
non-sleepable callers can iterate VMAs under RCU without falling back to
mmap_lock, changes both functions to return an int error code, and converts
the BPF task_vma iterator to use it.

[ ... ]

> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index af0f46fa7af3c..84e2fcbfae9b5 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c

[ ... ]

> @@ -500,13 +536,14 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
>  			goto retry;
>  		}
> =20
> -		vma =3D NULL;
> -		goto fallback;
> +		return err;
>  	}
> =20
>  	/* Verify the vma is not behind the last search position. */
> -	if (unlikely(from_addr >=3D vma->vm_end))
> -		goto fallback;
> +	if (unlikely(from_addr >=3D vma->vm_end)) {
> +		vma_end_read(vma);
> +		return -EAGAIN;
> +	}

[Severity: Medium]
Can trylock_next_vma() return -EBUSY or -EOVERFLOW with
vma_rcu_iter_last_end() at or behind from_addr?

mm->mm_mt allows in-place wr_slot_store updates on a live leaf node when a
single slot boundary changes, updating pivots[] without marking the node
dead.  With leaf node N initially holding NULL [0x10000, 0x13fff], vma_A
[0x14000, 0x15fff], and vma_B [0x16000, 0x17fff]:

CPU0                                 CPU1
bpf_iter_task_vma_find_next()
  trylock_next_vma(rvmi, 0x13000)
    mas_find() -> mas_walk()
      lands on NULL slot k-1 in N
                                     expand_downwards(vma_A)
                                       wr_slot_store: pivots[k-1] =3D 0x10f=
ff
                                     mprotect() -> commit_merge()
                                       vma_start_write(vma_A)
                                       wr_slot_store: pivots[k] =3D 0x11fff
    mas_next_slot()
      mas->offset =3D k, N still live
      mas->last =3D pivots[k] (0x11fff)
    vma_start_read(mm, vma_A) -> -EBUSY
  next_addr =3D 0x12000  <-- rewinds past 0x13000

Because trylock_next_vma() returns err immediately without checking
vma_rcu_iter_last_end(rvmi) against from_addr,
bpf_iter_task_vma_find_next() unconditionally rewinds data->next_addr to
0x12000 (or leaves it unchanged if vma_A shrank to 0x13000) and retries.

This breaks monotonic forward progress and can cause the BPF task_vma
iterator to revisit earlier ranges and emit duplicate or out-of-order VMAs.
Checking from_addr >=3D vma_rcu_iter_last_end(rvmi) and returning -EAGAIN
before returning -EBUSY or -EOVERFLOW would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217155756.3506=
853-1-surenb@google.com?part=3D4
