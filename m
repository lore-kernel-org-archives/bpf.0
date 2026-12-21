Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852541;
	b=BvsGLKWIOhSDIUecm5dtomRPjWgCkytYNy6qPZkDQY+0a0gTOlZjQEhw2kezFb4hby6/
	 ojRndK6zNrnLt6O+aP5yJ9/f6vjNRItHPWcbKC0uG+zCOvxvPlOoPqGjgJkC0rTCi3kP5
	 Dnf2XtM5VnGKoL9NhrJG9GKaAVFThOQ111xaq+JaTnoyfP47cMuYl7PNV12eivm3/VXD3
	 TCDcVcx3Li+w5mmys7ZxFSRVsfOaORyghgxoNsDwGED/f9EuB4kCf9jBR61j0adNo+lts
	 BSwKQqltj+wll+VWgdmjXUZjcLr4mu4xttBLEVzU9/W3vUxN5Kiu3aZlWsNV6Z0HNVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852541;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:Message-ID:From:To:Cc:Subject:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=crn0X78SLeuASiGNCLjpuXDVbotEFWvSLNkOB5c7GtM=;
	b=rNnAbp/ej3+N1NAueOXYZ/oW9Qrwnq8qdK3dZUBDVvuXAE59kxPmSmVvmivMK1C3oQKF
	 Ziaso+4vDP9BtXClFc4BSgK6ivt5jbvNu7r/ZY5iUG7key3dztEE64rBZGHsz3qBt0wTO
	 uPLYDg8YxCwlM4P6rrLwEpd5WOsV0ehlnTuF0C5HIFbw+ykx6SGv0Q3BX4KNmPKtK/8kQ
	 4142rfXYkOc8lcKFVvkdb5GUvLcMm/KhnHc/SX72tnRVkj0425dyg61/OH7mh89DFczRO
	 s9YGXejrsvBZNdK7tV5lfl5A5Ig5CQWz9dBkIzHWySJ5T0hqplvMUsAkZIxrI/oVhpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=velvetcuriosity.com;
	spf=pass smtp.mailfrom=cf-bounce.velvetcuriosity.com;
	dkim=pass header.d=velvetcuriosity.com header.i=@velvetcuriosity.com header.a=rsa-sha256 header.s=cf-bounce header.b=MyDGN1rn;
	dkim=pass header.d=cloudflare-smtp.org header.i=@cloudflare-smtp.org header.a=rsa-sha256 header.s=cf2024-1 header.b=FCCY11zZ;
	arc=none smtp.remote-ip=104.30.16.173
Received: from bg-bhd.cloudflare-smtp.org (bg-bhd.cloudflare-smtp.org [104.30.16.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDDF606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 11:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=velvetcuriosity.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.velvetcuriosity.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=velvetcuriosity.com header.i=@velvetcuriosity.com header.a=rsa-sha256 header.s=cf-bounce header.b=MyDGN1rn;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.org header.i=@cloudflare-smtp.org header.a=rsa-sha256 header.s=cf2024-1 header.b=FCCY11zZ
DKIM2-Signature: i=1; m=1; t=1797852540; d=velvetcuriosity.com; mf=PGIxYXVr
	aWhncXUyaWo1ZDV5N3VrbWpyZGIyZnlocXVhaHYyYXQ2anNxaXI2YWdhdWQ0dXFAY2YtYm91
	bmNlLnZlbHZldGN1cmlvc2l0eS5jb20+; rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:NIoQo+5JVudaWqhK0/82vME1Ptt7roBQYPGSU8kURHaq9whLmL15
	umzpba+bjL27UFjbERSSjjDH6eRWmHKjrqxgFciJkKGfwok/GjX6d798wxzLaFaIYWjpEcqV
	wvfXJC4l/jbKx/mucIBvz9tCbzwuDe6rUbRTj8rquJ3oVH+Zeqjrjwj4iM/BwrE9Yf8scgwo
	Gu1nNqlW9Si5zdnH39FeNzEsgfJnHQvNHN0PnC0plpV4sHKWndXA/hHfTuPOnuWnz9amiLov
	LCwX+h7Z/aDuatKpvHKNSeb2QTFJejgQIhiEbRk9Ho4M6+dl1Z8lLYJ3ur+ogc7RDxGioayW
	pg==;
Message-Instance: m=1; h=sha256:2qzni83lGb3IAMQtMpH4gXvzVafg4OQci+7pKqX3
	s84=:pc3sroNc5VSQaYlLFG+nkXuNBdqvrY/Lg7qxBIToJTY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=velvetcuriosity.com; c=relaxed/relaxed;
	h=Date:Subject:Cc:To:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797852540; x=1798457340; bh=
	crn0X78SLeuASiGNCLjpuXDVbotEFWvSLNkOB5c7GtM=; b=MyDGN1rngf0v8bZOhmz+uD15k9R
	8k78b5Slt7Nyns/dPwE8A3Xy1PrBdH62yOTKrCd7usJiXzGH3Yo7Mx8d+BbHw0xTKOjnEz1POxX
	DT4m5ZCDdJAngWfAT4s8mEWX2zMYYXdM5kWwLoXyvRm1SyHmT9qGTHBjfA6zPXuVZ//ot4oAwVY
	LKG/6Zz7S1/vf98IYZ7rlwUuRGUM24LEXqpqIFKcJUjNkyZp70E+L5Qn0XoE58Y2viA7hIXK62W
	8+IAIB4PRR1Yn18NRjRu/JWq3ME8ZXL7YnwJEADu6aNEUhSu6YIp5tIbIlyrVb/3Lrytez5Wp1y
	/idNeFN95MGMzTg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.org; c=relaxed/relaxed;
	h=Date:Subject:Cc:To:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797852540; x=1798457340; bh=
	crn0X78SLeuASiGNCLjpuXDVbotEFWvSLNkOB5c7GtM=; b=FCCY11zZmy4MB/aYOBEv+TOXLNN
	9ThNvlIdggXucia1qP4naOGPJy9E/f9kdSWaHRTbQEkmKUw3nFUrcpZuqN/eJ+TtPTScZKAZ33p
	yXLQnabnVynAL3fbwexgFncGsSG1HppYeTSxcviX9VZBTIj/1cd3hnXl3dPYfkBXKHVAvBlMjix
	LJQ085fWBXz5q/k+kVfbeq7bUC3kiws5jcZsEnFEd0U1AraM6ug7hpK5jH+ETXqZVbc7vGP8CHW
	kNgnlA5e6IJg9BeouEh9BoZIx2APcUJrVO58elIpvxmfsHccScR2IFsZS42fnFUw6GcetKuadmK
	Ivtng0DuRuLZ0oQ==;
Feedback-ID: velvetcuriosity.com:5:6:Cloudflare
Message-ID: <24stIfQpZ6oxQ5dw3mF37h0MQo3HBHnnoVfh@velvetcuriosity.com>
From: jan@velvetcuriosity.com
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Subject: [BUG] bpf: unbounded flexible-array walks bypass BPF_PROBE_MEM
Date: Mon, 21 Dec 2026 11:28:35 GMT
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=fixed
Content-Transfer-Encoding: 7bit

Source-checked commits (2026-12-20):
- bpf/bpf-next.git: 6eb627effe3d01088c29ad34b9d9434141efd8a3
- bpf/bpf.git:      db76e4b3b62c3466ba829ce49da26324be6ae1f2
- torvalds/linux:   87b69755cfd30f028f8f8822a7f1ea88036f7d88 (7.4)

Line numbers below refer to bpf-next unless noted.

Summary (static source audit only; no live reproducer or patch yet):
btf_struct_access() passes walk_flex_arrays = !type_is_alloc(reg->type)
to btf_struct_walk() (kernel/bpf/btf.c:8226-8228; 8146-8148 in bpf.git),
permitting walks with no object-size bound into trailing nelems == 0
arrays of BTF_KIND_INT or non-zero-sized BTF_KIND_STRUCT /
BTF_KIND_UNION on PTR_TO_BTF_ID | PTR_TRUSTED, PTR_TO_BTF_ID | MEM_RCU,
and CONST_PTR_TO_MAP (simulated as PTR_TO_BTF_ID with flag 0).

btf_struct_access() never marks the dereference itself fault-prone.
Because bpf_may_fault_on_deref() (include/linux/bpf_verifier.h:
2737-2745) returns false for those three types:

1. Plain BPF_LDX reads are not rewritten to BPF_PROBE_MEM /
   BPF_PROBE_MEMSX in bpf_convert_ctx_accesses()
   (kernel/bpf/fixups.c:2088-2101; CONST_PTR_TO_MAP also fails
   bpf_is_ptr_to_mem_or_btf_id()).
2. BPF_STX | BPF_ATOMIC (imm == BPF_LOAD_ACQ) loads are not rejected by
   is_load_acq_unsafe() (kernel/bpf/verifier.c:5568-5582; called via
   atomic_ptr_type_ok() from check_atomic_load() at 8264-8281).
3. ARG_PTR_TO_MEM | MEM_RDONLY helpers such as bpf_ringbuf_output()
   (raw memcpy() at kernel/bpf/ringbuf.c:628) accept
   PTR_TO_BTF_ID | PTR_TRUSTED with a constant non-negative offset via
   check_helper_mem_access() (kernel/bpf/verifier.c:8550-8552). For
   trailing BTF_KIND_INT flex arrays, btf_struct_walk() returns
   WALK_SCALAR with no flex-array size check (kernel/bpf/btf.c:
   7919-7920; bounded by check_mem_size_reg()'s BPF_MAX_VAR_SIZ in the
   verifier and, for bpf_ringbuf_output(), by
   round_up(size + BPF_RINGBUF_HDR_SZ, 8) <= ringbuf_total_data_sz(rb)).
   For struct/union flex arrays, it wraps (off - moff) % t->size and
   checks element layout (kernel/bpf/btf.c:7922-7926), so multi-element
   copies of fixed-size elements fail while a single-field copy (or
   single-element copy for unpadded single-member structs / multi-member
   unions with a scalar first member) at a wrapped offset still reaches
   memcpy().

bpf-next far-offset check (incidental):
check_load_mem() (kernel/bpf/verifier.c:8091-8098) checks
offset_is_far(&regs[insn->src_reg]) (reg_smin <= -BPF_MAX_VAR_OFF or
reg_smax >= BPF_MAX_VAR_OFF, BPF_MAX_VAR_OFF = 512 MiB). It misses
register offset ranges strictly inside
(-BPF_MAX_VAR_OFF, BPF_MAX_VAR_OFF), passes only
&regs[insn->src_reg] (ignoring insn->off in [S16_MIN, S16_MAX]), and
does not cover check_helper_mem_access(). (CONST_PTR_TO_MAP also
fails its PTR_TO_BTF_ID check, though reachable offsets are
0 <= insn->off <= 32767, far below 512 MiB.) bpf.git and 7.4 do not
have offset_is_far().

Candidate types:
- PTR_TRUSTED (constant register offset up to BPF_MAX_VAR_OFF - 1;
  variable reg_smax is also capped by offset_is_far() on bpf-next, not
  on bpf.git/7.4; plus insn->off up to S16_MAX = 32767 for BPF_LDX /
  BPF_LOAD_ACQ):
  mm_struct (iter/tp_btf/lsm), Qdisc (tp_btf/struct_ops), neighbour
  (tp_btf), io_uring_cqe (tp_btf), lsm_ctx (lsm/*), pid (tp_btf),
  posix_acl (lsm/*). (Only BTF_KIND_INT tails hit the early
  size-unchecked WALK_SCALAR return above; pid and posix_acl are
  BTF_KIND_STRUCT.)
- MEM_RCU (same offset bound; in_rcu_cs(env), CONFIG_NUMA_BALANCING):
  numa_group.
- CONST_PTR_TO_MAP (insn->off only, up to S16_MAX = 32767):
  bpf_bloom_filter, bpf_queue_stack. For maps <= 32 KiB on 4K pages,
  __bpf_map_area_alloc() tries kmalloc_node() with __GFP_NORETRY
  (falling back to vmalloc on failure); reads at 0x7ff8 past a small
  map are normally direct-map OOB (slab/page-allocator) rather than a
  page fault unless that fallback or an unmapped page boundary is hit.

Privilege & threat model:
Requires CAP_BPF + CAP_PERFMON (or CAP_SYS_ADMIN) in init_user_ns, or a
delegated bpf_token with those capabilities in token->userns and
passing security_bpf_token_capable() (kernel/bpf/token.c:12-28). Kernel
BTF via check_ptr_to_btf_access() also requires gpl_compatible
(kernel/bpf/verifier.c:7223-7228; check_ptr_to_map_access() at
kernel/bpf/verifier.c:7399-7462 does not check it). lsm/* hooks require
CONFIG_BPF_LSM with "bpf" active. No new confidentiality impact over
CAP_PERFMON; potential oops/panic only if a read hits an unmapped page
(KASAN-only crashes are out of scope).

Possible fix direction:
Propagate an optional (NULL-checked for btf_struct_ids_match())
bool *may_fault from btf_struct_walk()/btf_struct_access() (set upon
entering the flexible tail; defensively also check max_off + size >
t->size or overflow) through check_mem_access(). When set:
- In check_load_mem(), for BPF_LDX, save a fault-prone ptr_type via
  save_aux_ptr_type() so bpf_convert_ctx_accesses() rewrites the load
  to BPF_PROBE_MEM / BPF_PROBE_MEMSX. For CONST_PTR_TO_MAP, either save
  PTR_TO_BTF_ID | PTR_UNTRUSTED (which rejects converging faulting and
  non-faulting CONST_PTR_TO_MAP or other non-mem/non-btf_id loads on
  the same insn with -EINVAL) or extend bpf_is_ptr_to_mem_or_btf_id()
  (also used in save_aux_ptr_type() merging, where non-faulting
  CONST_PTR_TO_MAP + PTR_TO_BTF_ID | PTR_TRUSTED would merge to plain
  PTR_TO_BTF_ID and rewrite to BPF_PROBE_MEM) and add a
  CONST_PTR_TO_MAP case in reg_type_mismatch_ok() returning
  !bpf_may_fault_on_deref(type) so converging types cannot drop
  PTR_UNTRUSTED or hit verifier_bug_if().
- Reject may_fault when BPF_CLASS(insn->code) != BPF_LDX (or return it
  to check_atomic_load() for BPF_LOAD_ACQ), and reject may_fault when
  value_regno < 0 in check_ptr_to_btf_access().

Disclosure (Documentation/process/generated-content.rst):
Analysis and report text were drafted with AI/tool assistance and
reviewed against upstream source at the commits above before sending.
Fixes: has not yet been bisected.
