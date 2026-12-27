Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412465;
	b=LeUZ+Up9zJUT0C79LQLcyj2GKyo2e2snwGPZ81X9W4xq7DbBn/bya7zP3ORriOfFnEqy
	 o6Shyig2hF4yWwvu6zSvY3lyyW/46Q+iYOoFhhz2+4o7ldAqKxTL9MgiZBpx8fpJ7cjp+
	 1pxMDU4/I/QmnMdPovnVj2I334Tem251eFE5ZVeBRLV05d6HqJY3TvwnDxo1h3JlzXCn5
	 vdYEZGE7HhOjbAqCUDY/nzyaniKC2BW178YDBmF0aDK/5+Gm7Vllz9xvyxbgLz5AoSyqD
	 lM67Jqa3W9ToSFFDpgKb++82PDxPvrG/jC56fckqWE9S+ItXdAurlB6q4oRh6IEkE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=895eZdkaVFBfrxhwDFkLrLlspB9JYbWzxxt8Dp3wo54=;
	b=wcYybatZqA7Nj1RTjKZEDNSbErmeGqHUhHhSVIufC6foBZoeJ3ZMks3LJSXwNL6dYBYO
	 QHlC57i1uN1+Uh87guvNPnkfDcWGXN79xUjEHpw0yps3Kgl6eoNrqTq3tlliYj0uGhCTd
	 uBkczQ6VxytzzpfyD4JMt3SXLEMOjIKuELDsxmrWZF/Bs1usfHadcsQKXyYvgpugFAnfy
	 nM4ytnvWa1/PYoIx1jWgZWmWUo2HR+C+IHyUQl24aS9PcPVuI5zNsvkN91Tt2hbKIXBBT
	 O7EHkgjGxJEsQpwVfFeU9vy5wHs96Q1tR+op6Z0qBI248hJYIPPmu1NbtzPbIpJCHkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kP/MiUHV";
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71FE606A31F
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 23:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kP/MiUHV
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c568ad69ddso3367856e87.3
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 15:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412463; x=1799017263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=895eZdkaVFBfrxhwDFkLrLlspB9JYbWzxxt8Dp3wo54=;
        b=kP/MiUHVCwjTdm8NM90hycVZM6JhEA52GbR1iz9foz8bNrxgfTv53JSoM3BN+C7zdu
         k/uWphCBSDlb9WaUNusXizRkhwB8ihumNjqVjkLEG08D0MURCEn+23iV9t18HEfr5eJB
         m7s4riN/h2tRLioXk4qMV+7KslOIjUff56p4Xo5ucXaJKv1/QxTNHegIe3RC0TPxlwZA
         3fynQNWAYa7S94SqvPRMJUSuwEidY6Oey3zF1DGeV3A58Kyvs6XCdb0hi+Shm0tuhbGu
         DWOaIZudksv0JR0qPHWGgpkI7CDU8ifYP7KaLFjjifAwIoAt3nqaenpXMUnXMFGVxfKT
         oK9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412463; x=1799017263;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=895eZdkaVFBfrxhwDFkLrLlspB9JYbWzxxt8Dp3wo54=;
        b=wRDusCr/vZPjcI0306OXvD5hastmsMwWjNKkWPN6VYObGzxxt7ZGBQVc7OuAMK2w7c
         23gjVwb5fnoEzVxALsUw/ImxzBbPVmqkFRxkWVq+Z9vk47KVUVXgPEhT0cQaumPOdRmA
         HmqL+iyOxNjPquWJWjeGQhevT2B2XHH6+jTqg7GSvK3FWcbHhrQKRHPsxpKrI80AxHiM
         eXYL3HPoXB5sySzHIiDkr2hqLQhJWOpXQy00enfFZ/x/htZGr68YNuTCWKOUrtMrYY1v
         /dQ6zRGcYxIflH5UUQwtdSqZf+uQu1EKJTFywgmQ5BvhA6QzW00De1dzmgpOFu/iTns8
         A6WQ==
X-Forwarded-Encrypted: i=1; AL+hErHyJjl4WAXP6MXXUF1vg61PE+f1W46jb/0ta1J+CkMbZHTRiEnSGQDVq/g6i21z31YZQAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9V44chO0ARPlvP709e47W46ikjZLpiOousWB/Nh0O6MZAfay1
	EdohkQ/gIMf5wRKaPt40VObQB3o0joyB+mQ//7iwHTjzNwRhewW/+Ltb
X-Gm-Gg: AZFdTZeiZ1f3f+A3CVdxtsMz28VpWFxueLqzwlwMA9bBWZ+uCJhSG8YJyOUHo+qYBlJ
	FosKY0YWTFXH14aJqsC8eXeH5ThboH64wgjbtLEDZi+YdUze5+JOu5t4sKHhGLBs7kbPBgGKykj
	zPd+yZdrcngq77KBadtVUvXy4qCz+gS6tE72r3wJACxY/ZKdfDyBCvw8XphcwXiuEY1eKC3M4qh
	pA1ciddKSKZSX2Qx9oJgFH7e7MoRerA2Z/YtLsC4pRbfUQ/IN6iek4KBaLJdNkeql9YKMicBnXW
	4rKMJwcTdgD+Av1r8mUX/e4fpAnjJFkrGDBz1ybRb6AwrIwvGaZMLGBCnVnsEJ3jIaVX1oekQuX
	OM9yS6wiJzqdWbKc1QzmECVRQuRyp2K3+k/avRtQLwTtS6sdzAVVvLGShLC15pQ7KlPiviypLJi
	1/JVfXBmr4BT4VhUDkN3b5AJ1bWUebr/qgM+Ib6t7N3bsGZHduNkt8KuSd6bJdZ+r1NZZYRsBbL
	BIkPp5p6mO1rk9FGFvkci304xY/MZnMO7FQI4keXZ+lStZCEakQdebah9ljfUm3ps0S4OB6agxv
	aypFHO47Jy5BlVIchEhKfmdxy1bCiWKarCn11Hg1gFsKPJiKHGEoWWZWcth68TeMD4ox0OVOyVt
	ERUB05dP785mavSjsy4G8RbIqSz9g5GWuoTcGm8vad1M854292pI7qoA=
X-Received: by 2002:a05:6512:3c91:b0:5c5:cfe1:37f1 with SMTP id 2adb3069b0e04-5c5cfe13e23mr2106452e87.62.1798412462749;
        Sun, 27 Dec 2026 15:01:02 -0800 (PST)
Received: from localhost.localdomain ([104.167.196.105])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea270e8sm4896445e87.82.2026.12.27.15.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:01:02 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ichimoku Kagenou <elmokinghamae259@gmail.com>,
	bpf@vger.kernel.org,
	dwarves@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>
Subject: [BUG/PERF] libbpf: btf__dedup() approaches O(N^2) on Rust enums (+ ~9% in discarded pr_debug)
Date: Sun, 27 Dec 2026 18:00:45 -0500
Message-ID: <20261227230048.7236-1-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

While profiling pahole's BTF encoding on multi-CU Rust objects
(rustc 1.101.0, pahole 23e59e8 synced with libbpf mainline via
028149b, 2026-10-02), I hit two bottlenecks inside libbpf's
btf__dedup() that may matter as Rust BTF support moves forward.
(I haven't re-tested on top of the Dec 23 libbpf sync posted to
dwarves@, so line numbers below are from 028149b.)

1. O(N^2) bucket scans in btf_dedup_struct_types()

btf_hash_common() (btf.c:4565) hashes name_off, info, and size, and
btf_hash_struct() (btf.c:4737) adds member name_off and offset while
deliberately excluding referenced type IDs (since they may not be
deduped yet).

For Rust enums, each monomorphization generates nested
DW_TAG_structure_type entries sharing the same short variant names
(e.g. Some, None, Ok, Err, One, Pair, Named), field names, and
offsets.  When many structs share the same name/size/field layout,
each new candidate does a linear scan of the growing bucket ->
overall cost approaches O(N^2) for that name class.

Note that pahole already emits these inner structs in BTF today
(before DW_TAG_variant_part encoding lands): on the larger test
object below, the deduped BTF contains 97,309 types (92,174 STRUCT,
0 UNION).

Scaling a synthetic multi-CU Rust corpus 4x (8 CUs x 160 types/fns ->
16 CUs x 320 types/fns; pahole built with -O2 -g
-fno-omit-frame-pointer):

  big_merged.o   (~239,712 DIEs, 11 MB):
    btf-default:  0:00.44 wall,  26,896 KB max RSS
    btf-merge:    0:00.45 wall,  77,180 KB max RSS
    (perf record: 1,691,126,309 cycles)

  huge_merged.o  (~958,144 DIEs, 41 MB):
    btf-default:  0:05.67 wall,  90,640 KB max RSS
    btf-merge:    0:05.70 wall, 199,160 KB max RSS
    (earlier btf-merge perf run: 0:05.31 wall, 199,120 KB max RSS,
     20,259,965,085 cycles)

A 4x increase in DIE count produces ~12x more cycles and ~12-13x
wall time, regardless of --btf_features=force_cu_merging.  In the
huge_merged.o flat perf profile (~11K samples, -F 1999):

  32.99%  btf_dedup_is_equiv        (~0.46B -> ~6.68B cycles, ~14.5x)
  13.19%  btf_shallow_equal_struct  (~0.16B -> ~2.67B cycles, ~16.8x)
  10.30%  btf_type_by_id (+2.29% @plt)
   8.29%  btf__dedup
   4.81%  btf__str_by_offset
   1.33%  btf__type_by_id
   1.02%  btf__name_by_offset@plt

Those dedup symbols account for ~74% of total cycles.  Surviving
duplicate STRUCT names after dedup in huge_merged.o:

  10240 One, 10240 Pair, 10240 Named, 5120 Some, 5120 Ok
  (Empty collapsed to 7, None to 6)

Caveat: this corpus is synthetic, and all Mod<M>Type<K> structs share
a 16-byte layout, which exaggerates bucket collisions compared to
mixed real-world crates.  Still, common layouts such as Option<&T>,
Option<u64>, or Result<T, Error> will typically share the same short
names, field names, sizes, and offsets in real Rust code.

2. ~9% spent in discarded pr_debug() calls

In the same huge_merged.o flat profile (-F 1999, default log level):

   4.77%  libbpf_print
   2.33%  __base_pr
   2.08%  __errno_location

Combined, print-related symbols account for ~9% of cycles; the
callgraph capture (-F 499) shows libbpf_print (4.01% total) almost
exclusively under btf_dedup_is_equiv (3.83%), matching btf.c:5466:

  pr_debug("%s '%s' size=%u vlen=%u cand_id[%u] canon_id[%u] "
           "shallow-equal but not equiv for field#%d '%s': %d\n", ...)

Because libbpf has no global "debug disabled" flag, custom callbacks
registered via libbpf_set_print() must still receive LIBBPF_DEBUG
messages since level filtering lives inside the callback itself.
However, when the default __libbpf_pr == __base_pr is active (as in
pahole without -V) or __libbpf_pr == NULL, __base_pr (libbpf.c:238)
simply checks level > min_level and returns 0, after callers have
already paid for entering variadic libbpf_print(), errno save/restore
(__errno_location), va_start, and the indirect call.

A fast path in __pr() (libbpf_internal.h:168) before calling
libbpf_print() — skipping only when __libbpf_pr == NULL or when
__libbpf_pr == __base_pr and the cached effective log level (honoring
LIBBPF_LOG_LEVEL) excludes the message level — could avoid this
overhead without changing behavior for custom loggers.

Reproducer (tested with bash; not tested with fish, kitty, or other
shells/terminals; override pahole binary via PAHOLE=/path/to/pahole):

python3 -c '
import concurrent.futures as cf, os, pathlib, subprocess as sp
import tempfile, time
pahole = os.environ.get("PAHOLE", "pahole")
for ncu, nt in ((8, 160), (16, 320)):
    d = pathlib.Path(tempfile.mkdtemp(prefix=f"btf_{ncu}x{nt}_"))
    def build(m):
        s = (
            "#![allow(dead_code,unused_variables,"
            "non_camel_case_types)]\n"
            "#[repr(C)] pub struct Alpha<T,U>(pub T,pub U);\n"
            "#[repr(C)] pub struct Beta<T,const N:usize>"
            "{pub val:T,pub buf:[u64;N]}\n"
            "pub enum Payload<A,B>"
            "{Empty,One(A),Pair(A,B),Named{tag:u32,val:B}}\n"
            "#[repr(C)] pub struct Node<A,B,const N:usize>{\n"
            "pub meta:Beta<A,N>,pub opt:Option<Alpha<A,u32>>,\n"
            "pub res:Result<B,u64>,pub pay:Payload<A,B>,"
            "pub flag:bool}\n"
            "impl<A,B,const N:usize> Node<A,B,N>{\n"
            "#[inline(never)] pub fn score(&self,k:u64)->u64{\n"
            "let a=match &self.opt{Some(_)=>1,None=>0};\n"
            "let b=match &self.res{Ok(_)=>2,Err(e)=>*e};\n"
            "let c=match &self.pay{Payload::Empty=>0,"
            "Payload::One(_)=>1,Payload::Pair(_,_)=>2,"
            "Payload::Named{tag,..}=>*tag as u64};\n"
            "k.wrapping_add(a+b+c+self.meta.buf[0])}}\n"
        )
        s += "".join(
            f"#[repr(C)] pub struct Mod{m}Type{k}"
            "{pub f0:u64,pub f1:u32,pub f2:u16,pub f3:u8}\n"
            for k in range(nt)
        )
        s += "".join(
            f"pub fn fn_{m}_{k}(p:&Node<Alpha<Mod{m}Type{k},"
            f"Beta<Mod{m}Type{(k+17)%nt},{(k%6)+1}>>,"
            f"Payload<Mod{m}Type{(k+17)%nt},Mod{m}Type{k}>,"
            f"{(k%6)+1}>)->u64{{p.score({k})}}\n"
            for k in range(nt)
        )
        rs, obj = d / f"cu_{m}.rs", d / f"cu_{m}.o"
        rs.write_text(s)
        sp.check_call([
            "rustc", "--edition", "2021", "--crate-type=lib",
            "--emit=obj", "-C", "debuginfo=2", "-C", "opt-level=0",
            str(rs), "-o", str(obj),
        ])
        return str(obj)
    with cf.ThreadPoolExecutor() as ex:
        objs = list(ex.map(build, range(ncu)))
    merged = str(d / "merged.o")
    sp.check_call(["ld", "-r", *objs, "-o", merged])
    t0 = time.monotonic()
    sp.check_call([
        pahole, f"--btf_encode_detached={d}/out.btf", merged,
    ])
    print(f"{ncu}x{nt}: {time.monotonic()-t0:.2f}s ({d})")
'

I haven't prototyped a hash change for btf_hash_struct() since any
extra field hashing has to preserve FWD -> STRUCT/UNION compatibility
and unresolved type IDs, so I wanted to report the data first and ask
whether this is worth addressing in libbpf (along with a fast path
for the default __base_pr / NULL logger).

Best regards,
Ichimoku Kagenou
