Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204233;
	b=3xy7IAmk9rfGaB/jFDAd/WhM/m3sMJDT8DEe+lMi0en/ozY0pZEzWy8tPd9qyhK8tiTV
	 CJwdHSYCrly3B/BwP25OqaWKYRQyypbQ4LYWtPzyo9b2JWab5GnPT1M0EUTLvh8rIZXJY
	 AQSgfFEaro+dC6FLjdEAFt/+dS3vrsPQSE0pTAPBcYpXq63BZM+HO/mDcS1AiY3wfMtl0
	 Mu/26icX0kvFrf46efRjpgIukYkfHTPcULUkNzzwyMI8k+YfG4TAoGqlKaZ0zy3XWnztN
	 8sKeChCmwlKUAa6bl1aK+cvg23tm4QxUM7RvfTZ9nGytC5UZwz2k1q0cGIJ1o71bmfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8/bvRk/Vx2Fn1VdlMlttbNnGQlrUe/wQoPBnp9GXEfg=;
	b=YoqQhVFB62tia2l/M/k5YpVtI6UyPtZMG+oZ7o9QGyNFczk6m+d+pV59EMl3oRGAbBFZ
	 Aj+fuswNyvgkaUYjcKUIpeLqdUSfqwSTkL+Sohrco/P1MZYQZ4m+QkUFy6AmEE+u/G/EC
	 2Sp+E8yHM4TbQjBAgHjtJo/Q6JiFZOX0OpWOAn7Gno+UZ69fPxcplTGQUWlswbBWeYOqF
	 CypBN6kkGDwoTFBM7rtfa7w3Ej8TmsgveOtLT3A/egazuSdYxnAiyjP6JZbwHH4uuKukz
	 jDOU3Z4jV21ppAPfq5KkV+3Z4GaO8cNMTJIKbD+lrbIzkHfvlo/ne/Np/9vbyPr/BzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=vNq7j3Jd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78693606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78693606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=vNq7j3Jd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1642819f8f.2
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 05:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798204231; x=1798809031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8/bvRk/Vx2Fn1VdlMlttbNnGQlrUe/wQoPBnp9GXEfg=;
        b=vNq7j3Jdnx1lKz1gm7qKRkRsiqI7RPC8+cqhqeh/F7oJG7C6VnS2qLt2K5Z2G4k9u+
         sCrrDnTtln0OpYxPrQm3FDBNwXCMxVeBwVTqFviuQjoCtwwjsqk5UUoBkxRLpA6HU+Ms
         jwU6l3oEkH/nhjho/sNwNX6C0U5WgpYVk6msQWHHJnYJKO+iAEAk80L9GVSWHvW0e6p1
         XKwUP3+Zu/WcziBL4NEUY0MYMF2hJr6IDnV5lYCFTyGBKSSAHtkgLs835xdgm0Z0MaMn
         CVWY33P299EPKI+1C62CU/JPHBl4bC0zaj5Vdptg+u/+wWkrXS30Wez2bW+rSS9t5MFp
         YZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204231; x=1798809031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8/bvRk/Vx2Fn1VdlMlttbNnGQlrUe/wQoPBnp9GXEfg=;
        b=PP18WEX3Sp4/cE5EaIYt8m3Lf/jLCr5I/AXIfvvKFX2rulSgNeGD00qSQNWrII+fOV
         YiN4WzlgCSce6cfH1iSYHsc9wTrm5x4icdQRN2kwCVY3J/5CNzkdyig2AE5P66WSA/nd
         DAnBUYE/4gA7h/Gg45A6gbUrsDQvz6ZUrEFXjhdGt/LBhwWZLYEk/wUlCQ6YZTK0ARKH
         nu1AntohPj5Jl/3JR7Nyae0q8lQzYy5dMnh6FfUS9bNDhhySwyLXczU0cUIRV7cixZI8
         4jv2vtcguzSaw0D9N+wN44n9yLCt97W/BHpxQDCghVRWJrjx0oet0r8eJYkyoN/KOy9L
         ZC/A==
X-Gm-Message-State: AB4q+uGWw9wuVdzYrzXGrSnlrXThIGJBYGCWyr2A2LP6PIv4arEjbRV0
	qwDnLXBKWE7lqn2XVYKUQtZqIVsRD3y87XKpM7gUYCxYNCP89EjA+9DbTcS484DLce+Cxbze5dF
	i1kaFdHv1HdE=
X-Gm-Gg: AZFdTZfmS+un52JFYu8t+q/kixsa3ONtmygtI5poydmGuEhjE1YfuTxsNSnUyiZtdw3
	LfwencKMU3ZDJYaGlSKbqifAu21S8ThHwFQgulTKc+x7syT8bhDAD9jn4dkoDEW+TRgKSKryiob
	QcWFpexMmDyNltppTeOGHqoifz6oUiux/evwzwvFD2FG0BQM7On+xfX7Lq3L7WqP4usC+Z50IfT
	yvS2g8T8F2V9rBED4VTHWteU/G1ZAgifvQW2xvVelMzek+ZqaKVPElETpkgIvr8Et/fq20HVE8G
	jaPLhpQbERyD2hHEe2N3ZbSMDVjZ/+ev4MmzQvqmEwKXqVVib2EK8rwvfCxxFXphumTcSDP3f55
	46/VjR9EgX6vK65m/bB5UIRi7ulkbAXiYSvCrfIrNYLj6BfII7D2hvg0BemZf8qXVoKqk8zXL90
	L4BbmMaRuKT4iKzSgDF6OVpC/9tqsoUlx7NCqUdAFFCwTlQo38K89X3GOGgStyRFbGc2Wn3/rVe
	2vAtOmnVDbnNKFa7AVBNrIjrLkIj7iW3ZxaZu83vKX1Wt3b55gmD5hEfSbMGwKmrUyViHZG5t+a
	g+iQHsE/Xlf4jUZF6a3kVJn61SCmGU/oMjsth/nbryEU7b3eP5k8KLJElznMrAmrUNoUUbTAGVH
	FRvWn1L8+hOpApRIvzUMd/khSuqVDKsHDsuHNDCdVx3b+0ogkB9d2j5er6MrK51KEh/FpPeeeVk
	ZVD5+Mwd0iVJPe6PRFlFHdxaXflP4qExCYRD7An13dW6eV/1zN1RAiqCgn3/bdkHJeZtlp68pCX
	PuppD3+fRUr
X-Received: by 2002:a05:6000:3109:b0:4f1:3f11:970e with SMTP id ffacd0b85a97d-4f13f11973amr13399562f8f.18.1798204230929;
        Fri, 25 Dec 2026 05:10:30 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm40807007f8f.19.2026.12.25.05.10.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 05:10:30 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>,
	linux-doc@vger.kernel.org
Subject: [PATCH bpf-next 15/15] bpf, docs: Describe the length of the packet in the equations
Date: Fri, 25 Dec 2026 14:09:49 +0100
Message-ID: <20261225130949.55536-16-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document pkt_len, the search for a bound and its limits, 32-bit jumps on
packet pointers, and what the verifier still cannot prove.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 Documentation/bpf/verifier.rst | 160 +++++++++++++++++++++++++++++++--
 1 file changed, 155 insertions(+), 5 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index d6af2f6308..2c01430aed 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -281,6 +281,10 @@ goes with the largest offset: 82 - 60 = 22 bytes after r2 are checked::
 This holds only for offsets up to 64K (``MAX_PACKET_OFF``). A helper that can
 move the packet data makes all packet pointers unusable.
 
+``r`` goes with the largest offset. If the size of the access is the number that
+the program added, ``r`` is too small. Then the equations have the proof, see
+`A packet has a length`_.
+
 A pointer also keeps how many bytes are checked from the start of the packet.
 The log shows that as ``min_len``, if it is not ``r``. If the largest offset
 gets below ``min_len``, ``r`` is at least ``min_len``::
@@ -401,6 +405,9 @@ If the two states are joined, an error is almost sure, and it costs a pass. So
 states with two types or two objects in a live xreg stay apart already in pass
 0, see ``bpf_hash_live_types()``. The same holds for a packet pointer with and
 without checked bytes. Values of two maps that have a join to mem are joined.
+If the length of the packet is tracked, a state at a loop header that has no
+checked bytes can still prune one that has some, see
+``flow_prune_with_pkt_len()``.
 
 N such xregs can make 2^N states. So this rule has a budget. If a pass is over
 it, the pass joins from there on, and so do the next passes. The states that the
@@ -597,9 +604,21 @@ cannot wrap::
   if (len > left) goto out           len = sym1, sym2 = len - left, sym2 <= 0
                                      so off + len = 64 + sym2 <= 64
 
-An equation has a cost. So this jump makes sym2 only if left is a constant minus
-a number, and len is in data_deps. If len is not there, the pass is imprecise.
-Pass 0 has no deps, so this example needs pass 1.
+An equation has a cost. So this jump makes sym2 only if one of the operands is
+in data_deps. If none is there, the pass is imprecise. Pass 0 has no deps, so
+this example needs pass 1. If one of two numbers has only one value, there is no
+sym2: the range of the other one shows the same. There is also none if nothing
+can use one of the two after the jump. In a loop each trip would have two paths,
+so there one of two numbers must have an equation already. If the loop writes
+neither of them, another register or slot must have a copy of one. If each trip
+gets both numbers from the trip before and changes them, as a binary search
+does, the loop must subtract one of them, or one is a constant minus a number.
+Two pointers to one object need no equation before the jump and no subtraction.
+None of these limits is for packet pointers. A jump that compares them guards
+the accesses behind it, so control_deps count there too.
+
+A pointer minus a pointer to the same object is a number too: the difference of
+their offsets.
 
 A jump can compare a number with its low 32 bits. Code with no 32-bit insns does
 that to test the carry of a sum::
@@ -625,8 +644,137 @@ largest size do not have to go together::
   equations      sym0        800 - sym0    800
 
 The check asks the equations for the largest sum. It does that for map_value, fp
-and mem. It does not do that for packets: their checked bytes are relative to
-the pointer.
+and mem. A packet has no constant size, see below.
+
+One equation is not always enough. The check replaces the syms of the sum with
+the other side of the equations that have them, one after another. See
+``max_of_sum()``::
+
+  __u16 off, len, i;
+  if (off + len > 64) return;        sum = off + len, sum <= 64
+  if (i >= len) return;              sym0 = i - len,  sym0 < 0
+  buf[off + i]                       off + i = off + len + sym0
+                                             = sum + sym0        < 64
+
+Each of these forms is the same number. So the smallest bound holds, and the
+search can stop at any time. It starts with the steps that make the sum shorter.
+Then it allows one step that does not, and then two. It looks at 64 forms at
+most, and only if the ranges have no proof for an access. For the size of a call
+that gets a pointer to the stack it always runs, because the bytes that the call
+can use are marked. The same holds for a pointer to a map value with a lock, a
+timer or a kptr, because the call must not reach it. For the offset of a pointer
+it runs only if the range leaves the whole stack or the whole map value. So
+``buf[a + b]`` can still be refused if a lock is behind ``buf``.
+
+Without CAP_PERFMON only the ranges count: the CPU can go on behind a jump that
+it guessed wrong.
+
+A packet has a length
+---------------------
+
+The length of the packet is a number that no register has: ``data_end`` minus
+the start of the packet. It has its own xreg, the log shows it as ``pkt_len``.
+A compare with ``data_end`` is a compare of an offset with the length::
+
+  end = p + len                      p = 14, end = 14 + len
+  if (end > data_end) return         sym0 = 14 + len - pkt_len, sym0 <= 0
+  csum(p, len)                       14 + len - pkt_len = sym0 <= 0
+
+``data_end - p`` is the length minus the offset of p. An access is safe if its
+end minus the length is not above 0. The check asks that only if ``r`` is too
+small.
+
+The linear data of a packet is one allocation, so the length is at most
+``MAX_PKT_LEN``. It is never below 0. The verifier relies on both limits, so code
+that sets ``data`` and ``data_end`` for a program has to keep to them. Native XDP
+drivers trust the length that the device reports.
+
+The offset of a compared pointer must be in 0..2 * ``MAX_PKT_LEN``, that is less
+than 1 GB. No packet is in the last GB of the address space. So the address of
+the pointer does not wrap, and the order of the addresses is the order of the
+numbers. LoongArch can have a packet there, so its limit is 64K. A helper that
+can move the packet data deletes the equation of the length: the next
+``data_end`` is another number.
+
+A loop over a packet needs no other bound than its end::
+
+  for (p = data; p + 8 <= data_end; p += 8)
+    sum += *(u64 *)p;
+
+At the first join of the loop header p is 0 in one state and 8 in the other, and
+the smallest length is 8 larger in the second state too. So the join has
+p = 8 * k and a length of at least 8 * k, see `The trip index`_. The next join
+lets p grow to ``MAX_PKT_LEN``. Behind the jump p + 8 is not above the length,
+so p is not above ``MAX_PKT_LEN`` after the addition, and the join after that
+finds nothing new. The cost does not depend on the size of a packet.
+
+The compiler can keep p + 8 in the register. Then p is a step behind the end at
+the header, and it grows to a second threshold: 2 * ``MAX_PKT_LEN`` minus 64K.
+A step of less than 64K stays in the range where the addresses have the order of
+the offsets, so the jump against ``data_end`` still counts.
+
+A loop can test one pointer and load with another that is a step behind. Then no
+access lowers the range of the first. The jump does: a pointer at or before
+``data_end`` has an offset of at most ``MAX_PKT_LEN``. The equations give this
+limit to the pointers that it was made of, as p in ``if (p + 4 > data_end)``.
+
+The checked range of a pointer can get smaller in each trip, if the loop checks
+another pointer than the one that it moves. If it still gets smaller after 16
+trips, the join sets it to 0.
+
+A trip over the packet takes at least one byte. So if no jump limits the trip
+index k, and there is an equation for the length, the threshold of k is
+``MAX_PKT_LEN``. Then 8 * k in the first loop above does not wrap, the jump lowers
+k, and the loop has a trip count.
+
+For the compiler ``__sk_buff->data`` and ``xdp_md->data`` are 32-bit numbers. It
+can compare two of them with a 32-bit jump, and the lower halves of two pointers
+do not have the order of the pointers. The verifier makes it a 64-bit jump if
+both registers have packet pointers on every path to the jump.
+
+What it does not know:
+
+* the metadata of an XDP program, the bytes from ``data_meta`` to ``data``. There
+  a constant check has to show the bytes, as before
+* ``n = bpf_ntohs(x)``, one check of n records, and then a loop up to n. The
+  compiler tests x for 0 before the loop, and this does not show that n is not
+  0. ``barrier_var(n)`` before the check or a check in each trip works
+* a length that a function returns, if the function is checked on its own. A
+  static function that gets only the context is
+* a packet pointer after a 32-bit move, ``w2 = w1``. clang can make one for
+  ``__u32 len = data_end - data``. A 64-bit length works
+* a second check of a pointer that was behind ``data_end`` in an earlier one, as
+  after a loop with a ``break``: ``for (; p + 4 <= data_end; p += 4)`` and then
+  ``if (p + 1 <= data_end)``. Such a program can be refused
+* a sum with a large number: ``if (data + off + len > data_end)`` with any u32
+  in off. ``if (off > data_end - data - len)`` works for any u32 in off and len,
+  because the compare is signed. With an unsigned compare the program must check
+  first that len is not above the length
+* ``if (data_end - data != len) return;``. Outside of a loop only an ordered
+  compare makes an equation of two numbers. ``if (data + len != data_end)
+  return;`` works
+* the length after a call that can move the data, also if the call fails
+* the length after ``if (p == data_end) break;`` in a loop, if p can also be
+  behind data_end and no equation relates the length to a number other than a
+  trip index
+* two nested loops over the packet that start at a constant offset, if the inner
+  one starts at the pointer of the outer one and runs to ``data_end`` too, and its
+  step is not a multiple of the step of the outer one. The verifier walks it trip
+  by trip and gives up
+* two pointers with one step, if one is compared with ``data_end`` and the other
+  one starts a step or more ahead of it and loads behind itself, as ``b[-8]``. If
+  they start at a variable offset, less than a step can be enough
+* a pointer that moves by another amount in each trip, as w in
+  ``if (v & 1) *w++ = v;``, if only another one is tested. Such a loop can be
+  refused if w can move as far as the tested one in a trip, if an insn behind the
+  loop uses w, or if they start at a variable offset
+* a loop with two exits, if only the first trip can take one of them and an insn
+  behind it is safe only for this reason. If the tested pointer starts at a
+  constant offset, the verifier peels the first trip and forgets the length after
+  it. So it does not see that later trips cannot leave there. This and the two
+  above can need millions of insns before the verifier gives up
+* ``if (p + a + b > data_end || i >= b) return; p[a + i];`` if no insn uses b
+  later. An equation has three numbers, and without b this one needs four.
 
 A join guesses them
 -------------------
@@ -1597,6 +1745,8 @@ Other limits:
 ``MAX_BPF_STACK``        512 bytes of stack; 2048 if the JIT supports it
 ``BPF_MAX_VAR_OFF``      a pointer that can be 2^29 away gives no access without
                          a fault handler
+``MAX_PKT_LEN``          a packet has less than 2^29 bytes of linear data
+``MAX_FORMS``            64 forms of a sum in the search for a bound
 ``BPF_MAX_TRIPS``        a loop gets ``may_goto`` if k can be above 2^32
 =======================  =======================================================
 
