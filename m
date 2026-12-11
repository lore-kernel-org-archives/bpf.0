Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974632;
	b=f/ZRFRfifyLz7egqiZH6mKcoQCxBQ3veJlpMLlU/qIKLXE5quCwnAahsEkuxtLaEciJm
	 QsTcSL0jAg85ioyGXXOQjJuFJvIexzl53iYpiuZrD9khQUGqNdecEJI0mteWpXDNqkF9E
	 1ahc8g/uj4aBu0v/1IJOj4Yrz+6k6lS6M1qhqz+ujSvJXcZ1nmqXR7ItcaQiYeAggpqMw
	 7DJ/EgRK5fQFzNGq74jh3HwdezjOkNiU/RFjLVUeoK/rpOBscvBVwqyJv1BY4UxGJj08U
	 QQfJjEOXC51XddBPnHpalLmpoq0G6v4EN4ojlV7qT+cuFAFURpncWX9szCS8v/8ZrcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oXDPd5zNqv41SGArU8PZ5iVJHhBuTInbzNcq/oTKyJ0=;
	b=d9PBMO1ao7Q1WalejDb9B9VzEwftighd0wuLfhSgeD5LDHVERfsYybulB7d7Lob/UZ4O
	 I5hVP7BRRPfs2WKlYiZDzdZdIyCASFYjzfGbZJsIujMOfO8yl3kgPdMw6OhTWWJbwZfto
	 7Hz6kJo0aQPvFReVeZbF6uVee2SBUUo0jUuxukFv2tXjqrtlFDUYUna4B5y73DwLIiR4i
	 I1/c/Qo7KdO9U5V9DIDU6R9Td6dg6V7cJBOMMvL3K7QIdJqDJzZ3fXdl7BeHN6FZKplm7
	 hzptLJleXut7kYQ+yUSfkoRrb4/Y81P1bQzS5tF5Y8yL+RbX87AhjiwIA6n84xCZEYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojJBu1ZU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CD0606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 07:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojJBu1ZU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CFFA1F0092B;
	Fri, 11 Dec 2026 07:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974632;
	bh=oXDPd5zNqv41SGArU8PZ5iVJHhBuTInbzNcq/oTKyJ0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ojJBu1ZUSST7H5nV8+VZ5fxNsr01uU+2eFUu7PLB9iusfwCbjGapKtEXtAChmRRvF
	 usNAWA+Fj+NsjxlqU3N6MpccBgJGXnHFRcG8hV5R0TZ01c7wJQDZ1jUYvVltNBArlv
	 OHmFl0nQnkraq4TWXS/lpMz0mEgDlTRGsBwAZDmVXNnSpu4PKDlwpzk9zwVstre4tn
	 1TGY9IVsAvk9Tk4eTQAwbzDkJRkWPisVIoxA2YuuBKklNtOwsgeSv1cgDcYd+xAuIF
	 aqyqpwoS/782QQFECMPyXPkgd44+ydw33DuHo53Z+0ZADH2ehUkBhU1nIVqFqqC9EL
	 Slk6PDnDTUJqg==
Message-ID: <sashiko-outbox-262800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2] bpf: Report RCU-tasks quiescent states in
 array and hash map alloc/free loops
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RWlzaHVuIEtPTkRPSCAoc2h1bjE1OSk=?= <dreamdiagnosis@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261211071834.3327922-1-dreamdiagnosis@gmail.com>
References: <20261211071834.3327922-1-dreamdiagnosis@gmail.com>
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
Date: Fri, 11 Dec 2026 07:37:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: missing cond_resched_tasks_rcu_qs() in
  array_map_free_internal_structs()
--

commit 3e8ff879126a5b5922d39ec7574f04c1bcbc6c9b
Author: Eishun KONDOH (shun159) <dreamdiagnosis@gmail.com>

bpf: Report RCU-tasks quiescent states in array and hash map alloc/free loo=
ps

This commit replaces cond_resched() with cond_resched_tasks_rcu_qs() in
array and hash map allocation, freeing, and uref-release loops so long
element walks report RCU-tasks quiescent states.

Link: https://lore.kernel.org/bpf/20260715215314.44423f47@fangorn/

> diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
> index ff13a7449dd18..b17a6b30f4a64 100644
> --- a/kernel/bpf/arraymap.c
> +++ b/kernel/bpf/arraymap.c

[ ... ]

> @@ -517,12 +517,14 @@ static void array_map_free(struct bpf_map *map)
> =20
>  				for_each_possible_cpu(cpu) {
>  					bpf_obj_free_fields(map->record, per_cpu_ptr(pptr, cpu));
> -					cond_resched();
> +					cond_resched_tasks_rcu_qs();
>  				}
>  			}
>  		} else {
> -			for (i =3D 0; i < array->map.max_entries; i++)
> +			for (i =3D 0; i < array->map.max_entries; i++) {
>  				bpf_obj_free_fields(map->record, array_map_elem_ptr(array, i));
> +				cond_resched_tasks_rcu_qs();
> +			}
>  		}
>  	}

[Severity: Medium]
As reported by Alexei Starovoitov on v1 [1], should
array_map_free_internal_structs() just above array_map_free() also call
cond_resched_tasks_rcu_qs()?

array_map_free_internal_structs() is the map_release_uref callback for
BPF_MAP_TYPE_ARRAY and walks all max_entries calling
bpf_map_free_internal_structs() with no reschedule point.

Closing the last user reference to a large array map with a bpf_timer,
bpf_wq, or bpf_task_work field leaves the task an RCU-tasks holdout for
the entire scan, stalling synchronize_rcu_tasks() callers such as
ftrace_shutdown() and risking soft lockups on non-preemptible kernels.

[1] https://lore.kernel.org/r/DNGTNG63145N.14SYCO0YQDQ5L@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211071834.3327=
922-1-dreamdiagnosis@gmail.com?part=3D1
