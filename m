Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980431;
	b=tC9NwrlwTN5/glIYaOjWi1ONQ7Q9z7fzm+OzFcxcsMPEK75EBuP7qBynCW9c9uXKcWbr
	 QptbsUR9vyna1qu54wFyITnZPHJ2pmMYKgSDUZJpqlcGWDD6MRYK8WxovxRA5zcJsvECa
	 W0IbApJC/J/Apj1tSKYGW30XMlaVxoXvDvBdPcgILlXzWp3f+CBd4fOgGRM5UG1RfgIc7
	 l9P3+a1JioD5pNzjgIawPqKHZ6qA+jBR7bSUh4I9PUSF54fs60Jj5CYtVj7Kwtky4dlme
	 KD7bpeolp5fVb5FjX1XEksFdccI+EE8LjPSdu9DxUTwf8tgu37vcYMjXzH/se4D5mWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jEIypB5JT8Z1yudhG/FlPk8tJemGT9g04zuSduVOwXY=;
	b=gQrN/Hwe0yGlTlkju/7uwC8B27wzt8F5ii8ejAgKGh33kMgMvH529o6UNFLhzJtrTAZH
	 /fl2LbFnZEOTQ0OZL4TG6Kp/kS6hXHq9uhwavS1objssT5zcYTyXNT6ZairNFkAz8ZlcK
	 fUiQd9gp1OP8UVrQarn0dReJuje2KthfOvgiaCnZW4LPndmE14oHNkH5//RTXddfD51hA
	 EzO5YGH8l1WgXnJwuO1TTJedMBmg9CcHDcyi64MJoWywbUrPidMuTaOWs2YyZSapSka+E
	 0fj0QkqQFDhlF/SeMGfKmEvE1it4c4YjkuSwK5dCpIwffRs+sPfmKtiWj6cQMMLFEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBx42KSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EFC606A33B
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 09:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBx42KSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D69F1F0092B;
	Fri, 11 Dec 2026 09:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980431;
	bh=jEIypB5JT8Z1yudhG/FlPk8tJemGT9g04zuSduVOwXY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KBx42KStoSCF+JIzSSao+GyzoaHd4EzBHvDrwnWFioxr8z50fl8LO2n1W96lXtxsB
	 j1ljZfFBtqzpxtfiARibNbEFucojp2+xBwEn6PX3wQDBKNWw0kr9nXD+csKEa84W1w
	 QurUmIK4nHfbsdBCfcATLC3Uak5KOznxWZ3oulviO4rqFHIKptdudnbrRqjMeNKM7l
	 21dd12+Lj9aE0/VUJzewk6A9jtZ2UqQpwuigNxsVQsL1vVh5pEdyieYDejq6nCgknk
	 qyZS2iYV5ZUto6paHXrWF/0NaU8gjtjXHbCjQKogJSyt+CdwtHzCFct4lYmgvO4IMD
	 olk1/Kp2e64qg==
Message-ID: <sashiko-outbox-262970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3] bpf: Report RCU-tasks quiescent states in
 array and hash map alloc/free loops
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RWlzaHVuIEtPTkRPSCAoc2h1bjE1OSk=?= <dreamdiagnosis@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261211085720.3408761-1-dreamdiagnosis@gmail.com>
References: <20261211085720.3408761-1-dreamdiagnosis@gmail.com>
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
Date: Fri, 11 Dec 2026 09:13:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: per-element rhashtable stop/start causes ht->lock thrash
  and O(K^2) walk
--

commit 7981d9cc9fc8d8e15f5469ed712313dffc78c480
Author: Eishun KONDOH (shun159) <dreamdiagnosis@gmail.com>

bpf: Report RCU-tasks quiescent states in array and hash map alloc/free loo=
ps

This commit converts array and hash map allocation and teardown loops in
arraymap.c and hashtab.c to call cond_resched_tasks_rcu_qs(), and
unconditionally stops and restarts the rhashtable walk after every
element in rhtab_map_free_internal_structs().

Link: https://lore.kernel.org/bpf/20260715215314.44423f47@fangorn/

> diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
> index 3117339da751f..c2dd1387cd439 100644
> --- a/kernel/bpf/hashtab.c
> +++ b/kernel/bpf/hashtab.c

[ ... ]

> @@ -3380,11 +3383,9 @@ static void rhtab_map_free_internal_structs(struct=
 bpf_map *map)
> =20
>  		bpf_map_free_internal_structs(map, rhtab_elem_value(elem, map->key_siz=
e));
> =20
> -		if (need_resched()) { /* Avoid stalls on large maps */
> -			rhashtable_walk_stop(&iter);
> -			cond_resched();
> -			rhashtable_walk_start(&iter);
> -		}
> +		rhashtable_walk_stop(&iter);
> +		cond_resched_tasks_rcu_qs();
> +		rhashtable_walk_start(&iter);
>  	}
> =20
>  	rhashtable_walk_stop(&iter);

[Severity: Medium]
Does calling rhashtable_walk_stop() and rhashtable_walk_start() after
every element regress teardown performance and ht->lock contention on
large BPF_MAP_TYPE_RHASH maps?

rhashtable_walk_stop() acquires ht->lock to link the walker onto
tbl->walkers.  rhashtable_walk_start() -> rhashtable_walk_start_check()
acquires ht->lock again to unlink it, then rescans the bucket chain from
the head of iter->slot to iter->p to recompute iter->skip.

On close() of a populated rhash map with timer, workqueue, or task_work
fields, this turns lockless O(K) per-bucket RCU traversal into 2N
ht->lock acquisitions and O(K^2) rescans, contending with rehash workers
and concurrent walkers.

Batching the stop, cond_resched_tasks_rcu_qs(), and start sequence with
a periodic element counter (or need_resched()) would report Tasks RCU
quiescent states without per-element lock thrashing or quadratic walks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211085720.3408=
761-1-dreamdiagnosis@gmail.com?part=3D1
