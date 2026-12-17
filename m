Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551794;
	b=RAP9u3HOZaZmc+zGDJJum6zip/HkT5nZR5wiLKqECy7SCw4HFEnOP7pzd2SoeV1sMcPv
	 eVvCqr/yC24NycHZdeyeqRVHIIgVcRfnipP8gQ4183sozLurPan2lNS4TfjyHk1j3fFhx
	 hrIHE/3QKjRCVSYbmWK3Z8C9fIZiZ+8mArRHE6+3/RMS33TGIFgDYPXTMeckwGycskJJH
	 INzgvq/NVmJQ3ZDoaK096PqMyInBGbnJTpBpDOuTdZIfpbaCOZsxbnzcl6W71S4gVUjZo
	 Ql3jXA0t0Apk7wi0Lg3yNWqP6uLhlrsRHwiBa1/0i7VAnsaUk+ypRVP86B5HBPndosA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KuzfOi+AuDkHlTOwYaKCs4TrUFTbyd056WTFCQTPvAY=;
	b=r9oxjj0OuoO3csVHOVEkuzty1vuAGYn14KGNakbEA4b/+SDJHKvnjrSoMmlIUisJqMHI
	 KVt7JhenbriS6yq8rnXv7EeNmYrbAC4HNyL4YW8mVNsdlFTqVBk5DrFml/3b7ydQjFaN4
	 81cE+EDWCf39hcmFMRrKbIkVO1+kpFvN6yt8uibbKvd2qNkWtNvZMXKwwqUexuLr0WwvO
	 wLewESZfaqeG+DN5LUreBIgXqBD7VkK5v2hdoMl7Uijb1T+by28Qhl1eIFv2szy/sqEyz
	 WQCqtd45UzPWuE4bwqoZE7Zh7wvF6n9L3VQ5V/c5BCNlyp+17KJPH01RoPBUQ5gnPBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8Msd929;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A54606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8Msd929
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C7A1F000D9;
	Thu, 17 Dec 2026 23:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551794;
	bh=KuzfOi+AuDkHlTOwYaKCs4TrUFTbyd056WTFCQTPvAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8Msd929EnjGEW/FfeG5l6l+1HcicclKrwMFY/PiZ7m7ERJdTld0mRiDQqLys2Ez7
	 mk9uFb60mRLnsID4s9G+hTq43RyH6ffILbihbIj+1MtRmxiSfxzLyRgD2ylZhjmjFT
	 blHnQUVxF7n6yvSqZ091UJvRn3xGjVo2gzu0GI0gZvnKezpS742kijOKJCF1Plq4sJ
	 0AhSQN2umFjAx6glhbavUkpOpH3cvHq3qV9ap3jTpp3PFXa9QtX/HhMZWoqvDIAAOS
	 f0vrXkK9Q99bAvF59qZJl/zRFUSFxN4CRJF+wYDt086mOqtjb0KDj8nB0h5egYVvDS
	 8RijMg3N6xcRg==
Message-ID: <sashiko-outbox-276433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v6 22/36] bpf, preload, oomd: account for clean
 file cache in threshold policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "Lian
 Wang" <lianux.mm@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "David
 Rientjes" <rientjes@google.com>, "Suren Baghdasaryan" <surenb@google.com>, "Josh
 Don" <joshdon@google.com>, "Sweet Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi
 Zhou" <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Chris
 Down" <chris@chrisdown.name>, "Peter Zijlstra" <peterz@infradead.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo Molnar" <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
References: <cover.1797549893.git.bgardon@google.com>
 <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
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
Date: Thu, 17 Dec 2026 23:56:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf, oomd: typed const char ksyms break
  vm_node_stat/vm_zone_stat resolution
- [Medium] bpf, oomd: reclaim_wq_cb() flushes entire root_mem_cgroup
  rstat tree
- [Low] bpf, oomd: memcg_stat_bytes() omits 32-bit truncation when
  long_sz =3D=3D 4
--

commit 5d5fb5ec4b88fbb4aa694ffc0d3dc6ebffd1bcf6
Author: Ben Gardon <bgardon@google.com>

bpf, preload, oomd: account for clean file cache in threshold policy

This commit credits clean evictable file page cache when computing available
memory in oomd_threshold.bpf.c for both global and scoped memcg modes, and
flushes memcg rstat in reclaim_wq_cb() before re-checking headroom.

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/pr=
eload/oomd/oomd_threshold.bpf.c
> index ca9ceddaffe87..8e2c3289a6cd9 100644
> --- a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
> +++ b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c

[ ... ]

> @@ -21,7 +22,18 @@ enum zone_stat_item {
>  	NR_FREE_PAGES,
>  };
> =20
> +enum node_stat_item {
> +	NR_INACTIVE_FILE,
> +	NR_ACTIVE_FILE,
> +	NR_FILE_DIRTY,
> +	NR_WRITEBACK,
> +};
> +
>  extern const char vm_zone_stat __ksym __weak;
> +extern const char vm_node_stat __ksym __weak;

[Severity: High]
Will declaring vm_zone_stat and vm_node_stat as const char prevent libbpf
and light skeletons from resolving them via kallsyms?

libbpf only treats extern const void __ksym as a typeless kallsyms lookup;
const char gives a non-zero BTF type_id, causing both libbpf and gen_loader
to look up BTF_KIND_VAR instead.  Both arrays are ordinary globals absent
from default vmlinux BTF, so weak resolution zeroes their addresses.

As a result, bpf_ksym_exists() is always false on standard kernels, causing
global-mode base_free_bytes() to fail with -ENOENT and
host_clean_file_bytes() to return 0.  On kernels with global-var BTF,
libbpf rejects char against atomic_long_t[] and fails loading with -EINVAL.

Declaring both as extern const void __ksym __weak and changing
read_vm_stat_pages() to take const void *arr would restore kallsyms
resolution.

[ ... ]

> +static __always_inline __u64 memcg_stat_bytes(struct mem_cgroup *memcg,
> +					      __u32 index, __u32 long_sz)
> +{
> +	__u64 err_sentinel =3D long_sz =3D=3D 4 ? (__u64)UINT32_MAX : ~0ULL;
> +	__u64 bytes =3D bpf_mem_cgroup_page_state(memcg, (int)index);
> +
> +	return bytes =3D=3D err_sentinel ? 0 : bytes;
> +}

[Severity: Low]
Should memcg_stat_bytes() truncate the bpf_mem_cgroup_page_state() return
value to 32 bits when long_sz =3D=3D 4?

On 32-bit x86 BPF JIT kernels (CONFIG_X86_32), emit_kfunc_call() writes a
4-byte unsigned long return to the low 32 bits of BPF_REG_0 without zeroing
the upper 32 bits, and the verifier does not zero-extend kfunc calls.

If BPF_REG_0 holds stale non-zero upper bits, comparing all 64 bits breaks
the err_sentinel check and inflates file_lru or dirty_wb by at least 4 GiB.
Masking to (__u32) when long_sz =3D=3D 4 (and similarly for
bpf_mem_cgroup_usage(m)) avoids reading the uninitialized upper half.

[ ... ]

> @@ -216,6 +332,14 @@ static int reclaim_wq_cb(void *map, int *key, void *=
value)
>  	base =3D resolve_base_memcg(base_id);
>  	if (base_id && !base)
>  		goto rearm;
> +	if (base) {
> +		struct mem_cgroup *root =3D bpf_get_root_mem_cgroup();
> +
> +		if (root) {
> +			bpf_mem_cgroup_flush_stats(root);
> +			bpf_put_mem_cgroup(root);
> +		}
> +	}
>  	if (base_free_bytes(base, &free_bytes) || free_bytes >=3D target) {

[Severity: Medium]
Does calling bpf_mem_cgroup_flush_stats(root) in reclaim_wq_cb() flush the
entire host's cgroup hierarchy unnecessarily?

Passing root_mem_cgroup evaluates memcg_vmstats_needs_flush() against
host-wide updates and runs css_rstat_flush() across all possible CPUs under
the global IRQ-disabling rstat spinlock for every updated memcg on the
host, at up to 1 Hz while base stays below target.

base_free_bytes() only reads memcg stats on ancestors with finite
memory.max (and none at all when uncapped).  Flushing only the topmost
capped ancestor of base, or skipping the flush when no ancestor is capped,
would refresh the needed stats without contending on the global rstat lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797549893.gi=
t.bgardon@google.com?part=3D22
