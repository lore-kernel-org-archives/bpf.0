Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884035;
	b=fC1NeddE61kkEzGcYxmP/tfSDkpFeCYf1jaMNUdZ9hXfmn6XYoxsTSfWjJ3Q3ecT+I00
	 iBPF/7lrdVurLFxnP0565CV0BPp0usFEwGbHOOUyTpt8nmU42MTy7xfUUYCIyZMZeU+Tj
	 VcWhchpJwEoWo3LHsQUbQU4UkX6z3NJOarWzoXt7f3vqtrWX7W89UAEtnVbeUwicrL3Ie
	 JiT+WQf0HRlWwNPyRHLFMHiHN2JePLYf3NfJdtcDiJhSKp9kM/nLYymRTWjaSrE9t/zdX
	 DeSH9Nwu7WPHj3tz0TjEgJCbdegbzkBLfjPmfc0Tr+zI/ZIWUDAP/fGQjBEuyNDcSYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884035;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=U8fjmVAUri2OfRGAAnujDcoeF0v925DNhHC1n0nYjd8=;
	b=Y5PUOti+8OXjsc/BaGmp3orS5ZkWn1a4THe9qpLw+Yy4VLI0V3E2oJtvqM4Tq0RVnJK1
	 1jP+n2cScsFK4tezfAEJACkZIBbFwXXtVKifVqU/byBCdp/OUdn/3Y0wnJvzUxN1qxDsu
	 keRnXM/Dt58tj+RNblVa/YEYbRVJEDRxXRQoRO2Lvfdw8jZDrW2izdU6SEGLyGr3+cH06
	 TQEUuLty5NyCX3WYhCdk5XHOC5qNdTZmSH5vHqySuq2qVPgUI+FN8GRzAMQjCwzlEA960
	 iBFW4jHyMhNqT2w6oeIZsDAok7rJKIpA9HH/FDnkD8w2ooLHIjoLWy/0r6W3JQ7HCkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZWUNRoN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A7A606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 06:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZWUNRoN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26CB91F0092B;
	Thu, 10 Dec 2026 06:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796884034;
	bh=U8fjmVAUri2OfRGAAnujDcoeF0v925DNhHC1n0nYjd8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=PZWUNRoNQ2YXqBOR+gLWrgLzxLs1hqlmyxFwaUH/N1TzmsXZbonUhOb/G9xIfqqco
	 Cev59A3IQNQ4g7jLvarKDXEoY03sQqGG0smxMIqI/Mcmq1EC99Rw8cBCFY81zwAY6T
	 trEDItmHJkrPnWtrCCFLxAsu0yoNi7fQZF1JZxAn3gG3TXiUNLQHWaO4Euy0hA0CLl
	 lQcuVbLLnNqIEb6+oM+wbooZc9cfIrF229UUdXzgOyiGy05Y76KFQk4UrL7db7RSPz
	 eeBSz0mixS5U/Wm2G1u+y7KXyV9eTfVctlsAblmGQhddeeZUq26Ee0LUMD98LdRg9v
	 R5S2F86piGhqg==
Content-Type: multipart/mixed; boundary="===============2187139732015836070=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <d68ef5293908466eaae6a726c1e9be3a868a929bd38512889b631c60bcaeef02@mail.kernel.org>
In-Reply-To: <20261210054909.2538182-2-dreamdiagnosis@gmail.com>
References: <20261210054909.2538182-2-dreamdiagnosis@gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf: Report RCU-tasks quiescent states in percpu array alloc/free
From: bot+bpf-ci@kernel.org
To: dreamdiagnosis@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,paulmck@kernel.org,riel@surriel.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 10 Dec 2026 06:27:14 +0000 (UTC)

--===============2187139732015836070==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Report RCU-tasks quiescent states in percpu array alloc/free

TL;DR: Possible gap, not a bug in this patch: the cond_resched() loop in
array_map_free() for percpu arrays with special fields isn't converted, so it
may still stall Tasks RCU on many-CPU hosts.

> diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
> --- a/kernel/bpf/arraymap.c
> +++ b/kernel/bpf/arraymap.c
> @@ -26,7 +26,7 @@ static void bpf_array_free_percpu(struct bpf_array *array)
>  
>  	for (i = 0; i < array->map.max_entries; i++) {
>  		free_percpu(array->pptrs[i]);
> -		cond_resched();
> +		cond_resched_tasks_rcu_qs();
>  	}
>  }

This isn't a bug in this patch, but it leaves a gap in the same free path.
For a percpu array whose value has special fields, array_map_free() first
runs another loop with the same pattern before reaching
bpf_array_free_percpu():

    if (!IS_ERR_OR_NULL(map->record)) {
        if (array->map.map_type == BPF_MAP_TYPE_PERCPU_ARRAY) {
            for (i = 0; i < array->map.max_entries; i++) {
                ...
                for_each_possible_cpu(cpu) {
                    bpf_obj_free_fields(map->record, per_cpu_ptr(pptr, cpu));
                    cond_resched();
                }
            }
        }
        ...
    }
    if (array->map.map_type == BPF_MAP_TYPE_PERCPU_ARRAY)
        bpf_array_free_percpu(array);

map_check_btf() allows kptr and refcount fields for
BPF_MAP_TYPE_PERCPU_ARRAY, so map->record can be non-NULL here.  The loop
runs max_entries * num_possible_cpus times, and bpf_obj_free_fields() does
not sleep for these field types.

With the reasoning given in the commit message, cond_resched() here is a
no-op under PREEMPT, and where it does schedule it is not a Tasks RCU
quiescent state.  So the kworker running
bpf_map_free_deferred()->bpf_map_free()->array_map_free() would stay a
Tasks RCU holdout for this whole loop, and synchronize_rcu_tasks() callers
such as ftrace_shutdown() would still wait for it.  The per-element work
is O(num_possible_cpus) rather than O(1) for free_percpu(), so on hosts
with many CPUs this loop could take longer than the one being fixed.

The later commit in the series, af1c8bb8a4b6 ("bpf: Report RCU-tasks
quiescent states in percpu htab prealloc/free"), only changes
kernel/bpf/hashtab.c and does not cover this loop.

Should this cond_resched() also become cond_resched_tasks_rcu_qs()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48484518869
--===============2187139732015836070==--
