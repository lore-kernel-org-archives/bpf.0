Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291330;
	b=4IOjLyxs9ORXn/wU428fd6XizPAjlPhnRIt1KUWCLS6CDgFCaQ6gWlFCq3GqAKWW86pt
	 PW0EbI9kpZW4mANffb6sfDCs3N2nceLm+IPBFInoasx0CcRt6jwXyeqOcvEz0fKlww5Ou
	 soN2MMzmifgKrjKdIbCLjDYaNx96H1zYcueGGnQuYWAU31KZOBqfqurVsBW8W6R9OlWqi
	 YIP5kEpUqKNELUHKfZ//TG2eqM6w0+Y0i2ToCfaRs5ZOijlYhxPTysl/qPp/wQisjpiKV
	 kWeRySCgqs83TrpG/vP7c2tZhu4hp9TTNBOOlEox0kZhrYxYXkpkrYboCwHKffWhA4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w3sLCv/5HyQkx9ECFPmWYCFJ0auln3hhZ+Ae5q4bEd0=;
	b=uPXy11HhHrU7jaUpiKV/mHfbLVGgXX4U+akMlHjV5d0Gh5vD+S4hbiJe7TbKpdt8qtJS
	 /PtLd0ZAPEl6oF9FZomYut9Rxs/CjDQdhBNRrzPGsS/Bj4rPMyQ0mcWipJXUHDF+N4ptT
	 7JIgkFYyPJ9PCKkV23pRxDUAH8X+3O2m9vnV0GKlMwQLm7qwX3umCxdxqEmT6Xghm5Sfy
	 PBFX+uR1Va1TMBH288/RoaoyIe9m4zd5Zm+wkcj5GwqOtuOZQTREuuA+SpovmSZtPIbaH
	 jwiJGoHcvnWAhFObSSbInHWFEaCFB4nAUHYSy4AViWftGTBTbCaNJm+0eJiNY7Gmdtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=AkXoEwsT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4EC606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=AkXoEwsT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so37727485e9.2
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291328; x=1798896128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3sLCv/5HyQkx9ECFPmWYCFJ0auln3hhZ+Ae5q4bEd0=;
        b=AkXoEwsTS+RjdLVVxM/117d8hDwtPkLRB9FRKaNuGBeHimEih36I/X32W2OyddJziw
         av4BUsP25mSIUSt02Vq/tTQ/pPi0w4Es3NER/QWIsdwHZVtZxnGZwQNd+lB7UKYp+TBO
         cl2ceVgL6QqOyK44m52vvxHoqXoHP9NtyW0NLLl/8JN3Ic+HzT4qZgUQ0b6Z7ylMiDzx
         JRPuT49/XGjW17lkQ11p5K7tMVIcGzFjTzV/0gAfUHPtO9VzHq6sq+hI9uqqrlabTqcw
         I5Csudu47S8KaIynBKYm0uM/5gscVMmFzwHpnRcZM8jj4FESH4UuHnfUuJn2VNB4thQY
         X9Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291328; x=1798896128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3sLCv/5HyQkx9ECFPmWYCFJ0auln3hhZ+Ae5q4bEd0=;
        b=Kq3hb7nlBXshwNpPeyciUOei+PAJBlCgIVtJty46EjKrXL+IhcWllubul3R9M44Trc
         wbvi5YoigEoBKcBkMBBz454VxARnRSqA/epK7HkLXx9TuXaVsTJE5jqGP6nFZS9SeDBn
         GsrB9G1NHci9NWFAD2uVqktx2HZ7CEBaSGoH2ALcBXvDv8RL+SjS7DL7Pmrrn+3/UC4V
         0pN8vAz/JH7Z3ssv65nZXolKMRZyvMs6RUulub2hoS71XDTV+8aDh02Lsa822baExEOc
         ImAnA8/PDy8HEpDKeRLnr9IoV4xt8F56XVq6dkvqDL6k7AAGE/ILfi+WAAomOxqayCAo
         xViw==
X-Gm-Message-State: AB4q+uHWy1D9TBSvyAk+2MCKLtayJs/PP7Sj7v8S0MG1nqjgcaUJW19M
	IYHCU/kU4ZSs619LzATfM3Am8TDxn5ZbHhcO+YLNxF/ADtvLTb4BEwL+CI4pbIBYKvWmZpd2c1r
	VoT+0ahUhi1U=
X-Gm-Gg: AZFdTZe3sod+yw/NmRldxDHbDMDChZ0gsumEca/CRVSletk76B/iidL086+79g7xQdd
	dIMWHzaSMHrxWYpCLCykcjlicdy9kqcMJcwodHIY4ORV7+/rDl+AGH6aAyBNHQu4hep6KSM3kQ9
	f1A9m2M/w79uBcc4vepHixheeeDOy05hsBPP1NrAxZVVJoMD8FWS0YtE0kOsWUzKzM5D6YHlgLo
	cU2AvyDNr1/vrG96RDfyPxXHIkuTdVstZUzRsPx7W0DZ8Pq+d8Zn4Aq0LkngUK8g17nJKHlBq3U
	Fk5W6+31uIYec9sqlwAR/4tewW8EeEycY78H3liTZiWJV7WcfLl+L0SzZKeZvj8o/+0pYkKvXq+
	4venyoRIe7/hopfDH0Vo/Q5qy6L5BfC7vS3Db2iev1GAp62Y//xQP6g8+RfjBqm6San812R4ZOE
	rI5J5yTcoeAkTR8XTzBX36pjRcYD9nltRxtA/DLcbXeO+8fQazbjtCJYjB1vbWZ3Ram7O0pBzq9
	Tl6ablFfErQ5VD9Cyey/Jnzrcj7hR671jRl95Et5+rGR6P51XFLL3CTSW1m/AFEYpEvM33gad+Q
	7V5RUvJ87gWyp/1KSgcPUC6GwoaNrlMFqDAaHMIsAClhNA0Md+bPMYhzYd0bqXfvaoD+c80EOvv
	daoH0xEzNQG+ywy5z0m8FJFWH4i9mZ+qdP8wtVFpuPUxfP6eNDwErvHLy8dksgIEDvpqnF6h3zG
	F7Omm0Ma81WWGGDR4jihkftTT6iwtIXtWmpQXoaWpzzgM/zGkXArbKD8fs7UPyjOX5D5FgAXaGN
	iW4HI5y3KgzMnaKDRq34YGZ76rEt71VIpYNknIyeX5jtUvA
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdcf8c0d29mr225932775e9.16.1798291328233;
        Sat, 26 Dec 2026 05:22:08 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.22.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:22:07 -0800 (PST)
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
Subject: [PATCH bpf-next v2 15/15] bpf, docs: Describe the length of the packet in the equations
Date: Sat, 26 Dec 2026 14:21:26 +0100
Message-ID: <20261226132126.95296-16-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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
 Documentation/bpf/verifier.rst | 167 +++++++++++++++++++++++++++++++--
 1 file changed, 159 insertions(+), 8 deletions(-)

diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
index d6af2f6308..9ba08a6b6d 100644
--- a/Documentation/bpf/verifier.rst
+++ b/Documentation/bpf/verifier.rst
@@ -92,7 +92,8 @@ A frame has the registers r0 - r10 and the stack::
    +- equations:  r2 = 4 * r1, ...
 
 An *xreg* is a register or an 8-byte stack slot. Most of the verifier does not
-care which one it is. `Loops`_ adds one more kind.
+care which one it is. `Loops`_ and `A packet has a length`_ add one more kind
+each.
 
 A value has three parts, see ``struct bpf_reg_state``::
 
@@ -281,6 +282,10 @@ goes with the largest offset: 82 - 60 = 22 bytes after r2 are checked::
 This holds only for offsets up to 64K (``MAX_PACKET_OFF``). A helper that can
 move the packet data makes all packet pointers unusable.
 
+``r`` goes with the largest offset. If the size of the access is the number that
+the program added, ``r`` is too small. Then the equations have the proof, see
+`A packet has a length`_.
+
 A pointer also keeps how many bytes are checked from the start of the packet.
 The log shows that as ``min_len``, if it is not ``r``. If the largest offset
 gets below ``min_len``, ``r`` is at least ``min_len``::
@@ -401,6 +406,9 @@ If the two states are joined, an error is almost sure, and it costs a pass. So
 states with two types or two objects in a live xreg stay apart already in pass
 0, see ``bpf_hash_live_types()``. The same holds for a packet pointer with and
 without checked bytes. Values of two maps that have a join to mem are joined.
+If the length of the packet is tracked, a state at a loop header that has no
+checked bytes can still prune one that has some, see
+``flow_prune_with_pkt_len()``.
 
 N such xregs can make 2^N states. So this rule has a budget. If a pass is over
 it, the pass joins from there on, and so do the next passes. The states that the
@@ -597,9 +605,22 @@ cannot wrap::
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
+neither of them, another register or slot must have a copy of one, or one is a
+constant minus a number. If each trip gets both numbers from the trip before and
+changes them, as a binary search does, the loop must subtract a register from
+one of them or one of them from a register, or one is a constant minus a number.
+Two pointers to one object need no equation before the jump and no subtraction.
+None of these limits is for packet pointers. A jump that compares them guards
+the accesses behind it, so control_deps count there too.
+
+A pointer minus a pointer to the same object is a number too: the difference of
+their offsets.
 
 A jump can compare a number with its low 32 bits. Code with no 32-bit insns does
 that to test the carry of a sum::
@@ -625,8 +646,134 @@ largest size do not have to go together::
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
+most, and only if the ranges have no proof for an access. For a size that is not
+a constant, of a call that gets a pointer to the stack, it always runs, because
+the bytes that the call can use are marked. The same holds for a pointer to a map
+value with a lock, a timer or a kptr, because the call must not reach it. For the
+offset of a pointer it runs only if the range leaves the whole stack or the whole
+map value. So ``buf[a + b]`` can still be refused if a lock is behind ``buf``.
+
+Without ``CAP_PERFMON`` the equations bound the size of a call, but not the
+offset of a pointer, and they prove no access to a packet: the CPU can go on
+behind a jump that it guessed wrong.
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
+In a jump that tests the order, the offset of the pointer must be in
+0..2 * ``MAX_PKT_LEN``, that is less than 1 GB. No packet is in the last GB of
+the address space. So the address of the pointer does not wrap, and the order of
+the addresses is the order of the numbers. LoongArch can have a packet there, so
+its limit is 64K. A helper that can move the packet data deletes the equation of
+the length: the next ``data_end`` is another number.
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
+The checked range of a pointer can get smaller in each trip, if the loop checks
+another pointer than the one that it moves. After 16 joins that made a range
+smaller, each one takes half of the bytes that are left. The last 64 go one by
+one: a check in the loop, mostly for a few bytes, can keep them. If none is left
+after the pointer, only the bytes that are checked from the start of the packet
+stay. A pointer to metadata keeps all, because no length can prove the access
+instead. So do all packet pointers without ``CAP_PERFMON``.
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
+  static function that gets no pointer other than the context is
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
@@ -1596,7 +1743,10 @@ Other limits:
 ``LOOP_STACK_SIZE``      16 nested loops in a function
 ``MAX_BPF_STACK``        512 bytes of stack; 2048 if the JIT supports it
 ``BPF_MAX_VAR_OFF``      a pointer that can be 2^29 away gives no access without
-                         a fault handler
+                         a fault handler; for a packet pointer the offset of the
+                         access counts
+``MAX_PKT_LEN``          a packet has less than 2^29 bytes of linear data
+``MAX_FORMS``            64 forms of a sum in the search for a bound
 ``BPF_MAX_TRIPS``        a loop gets ``may_goto`` if k can be above 2^32
 =======================  =======================================================
 
@@ -1816,5 +1966,6 @@ unreadable          an xreg without a value: an insn that reads it is unproven
 unwind              leave a function with ``unwind_exit``
 walk                one check of the body of a loop
 widen               move a bound that grows to a threshold
-xreg                a register, a stack slot or the trip index of a loop
+xreg                a register, a stack slot, the trip index of a loop or the
+                    length of the packet
 ==================  ============================================================
