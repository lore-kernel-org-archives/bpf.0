Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797308280;
	b=evRapu5qozXVNPnrtt9iFZVf+/snWwnUWqlvZcUteI7FBqZ0hqokY6rxARDZKSH0p95p
	 1+IltzfbhCmK/yCz1zCfDUgHt8eZ5ThjlMoh27Hvw6STIyLNc38O10LeXQrHheIEh/8Hf
	 hGfbSfx+A4RrZvBpE85Zya0PYaGQd4p6TbvuxWBteED0Ht9TXGRQ+OfF8SgQVxrNTn7iV
	 T5n+fAy1esYYhBSn7MLBFlpeYnDlfrjssJ+A2PxdbY+3YtrEiQAM16/+FWtjGUXbIbR4Z
	 MdBKI5h32mhozVINZkkOlGLYViz0xr3mLG89yetB+V+WCNGbuFnonM4skRVHPtbyVwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
	b=vfrGFo9xGsTFNgqUq6NuQ0rXysS0djjpc+ks4xy6WvFHRYoP4DxcJUxcGAOaaW0a9Ci7
	 L+M53WPTjDSyT4MLfYEfOQLxKYoaUNavBxot0dRG/IUlIYU4Z2/j3UVd6yHz7wRqVcyAz
	 DXcsMAC8SyZCmCt/PLtz9xy/o/1heEecoV1f6vBspNxGwC4aACvCW9yqrfXbZkuY4X6eX
	 xqZqk13aaqEBdEeHz5NRKLyZvDf1ckX3REsJ8yezR9gX7dGUpErll2LUBbIrjWvGMIOQb
	 8DX9ilCScvAt/UMtqYhls3iBIq4/jv3hZGWvKoJzIMzolyxly7jQ+Q4uflDrRtYweOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcmRK3Rq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A9C606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 04:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcmRK3Rq
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf160dso306266c88.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 20:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797308278; cv=none;
        d=google.com; s=arc-20260327;
        b=KPfN5eOOjbLkmypAfABKG4whpiYaRZCKcKqoCSA2MbKIQ5rVX2u7RgSdYpdbVo5R1h
         DFvvOC33RXSwXEmFlXkDMwSQqMcWzysRVj/taNhpWd4LFTP9r5Qm9bug7Un7ZD5vEuBi
         k8u7SdLINSpdpwDop0XuRQ/r2QIanHdYLIFLDrpUcN0azt+R7MaDxPpH5z2dVwslu+3Z
         MbJmpBTfUqM6nC0jst3VAPcott8V+XoJXxfBmzC0TjOQngKC5vJUUjzHhvfh6y0SKMSr
         FdH87EWq8b9G6TL7FGrAY//FHx20SeVUGyOh299xH1yHlkg4X3KCYmD8dqvRh03JBXjU
         Rpog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
        fh=vup9Du34wbNhw3hVVrILXIKjaJaPI/jtmmVvZ8IUCR0=;
        b=EuVpefvtOhk6wte+wNQZux+B/nv8BqyseqaSajwkUj0tIlOrICDNejZft2P++uqSkA
         SNvOmUqkqB3nK8C9h9gs4/gKKhLWuLxKQuZODh0YjPT2E97f/dI2w1Ex/O4JY2YvlHEP
         vZul05zKG21zvIgiZW4G3LgEvWu6tKH6FUcebQtmheqpyw1qPI1w6qbDxcEeFrFujxLA
         u9IpDJM/3H2H1s8CPrRlX2dPEj3UbsNaKcfeiPxSsfqqZ9qGgwK9MApuCqL6GKa5QYp9
         efQjEvejANYRYFJbbP5y87GCwrZs+CmebqA9BqE/3Yd3rz3QvS5jGycYMnYeDCUyIygl
         +DLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308278; x=1797913078; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
        b=ZcmRK3Rqp3XRvzLtAj8bLNV9GgiL3gcIfusBkUtiQoc5uhjOm/GS2xV2p/Yl2LQcwt
         p32R2XLLAIB8lJGKKUElp71XPQgqWwJpqlbsMHuS0CScsZ8si+PhnTNPGL8gwH1dUhht
         lcIc8zL7g4fKGVxbJ1gHki1Xwdlwl2Ief2oGYErmM6x6G9G4QoNx0OUWdAbnv/cK4zlC
         xCrHjNSCxxxCCIBviK55FKlHScedt5n7Tuw9zKL3VXr0tK/8JHfCSaZv8pcorCM32zKv
         T0N20iOR9SNWDT1aUHngNMcSsTS6C859I01MEAMxHTmgx0ayGGqcBx5QUN0p0ngABmEm
         r1wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308278; x=1797913078;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Es0M4X+2xb3IljhAXbH2gOdKhxc4XkmPsi2w1YZNIO8=;
        b=0oCBLFw58mpgw9JfC4DSTym7Qj1Q6aLohiCd3hC2eHxnZIncEKdBqaWfgKGvFCWNwL
         q8qgTv7kCCJonEam2m8fYNXLKV/9AkHQk/ZRmtJlCfb5pKIA5Dw53PHAzNBjw3IMs66P
         GWjjbdnCOFE0FXEZX7gGni4UuTcBYtsZFCur3y4fbgs5ZMd/LZBLMs0ne8pnecXIgZh6
         Vf7RMBJ0zbKxGN5PGUZGV2XUyCO7AkdWf1TbgM0tuz/Fy+fjhs5iJDKswy3wVasidDGn
         SreibgA68qDysmPGzUpLVD7HTlEVj/Ng2X9os8uMyJ/50Az9s3kM+yBNP52rvBp+aoys
         lXOQ==
X-Forwarded-Encrypted: i=1; AL+hErHmhN2r1CK7pNx/n9BVRwC6PD+A8Bjy/xF81zdTNEQig8z4vPXIYIhfHXju56wTJXqAP5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oEpZJVg2uo5k5NiQ3jr/3jvJaSqxhy5NmiOeEUraSCfIu70kO
	KYp/L3XC3iRt5Mvffpw51O802+3lw/ZMad1B7qYR/qcqiKZmiwpilBYyQhssTK9z9SwNeQpD9kw
	sjVLT/avEGE5CzZBdNELDxxDkUk/c4lU=
X-Gm-Gg: AZFdTZfCZqEF728kSUGtKl5KtO8WPa7XV4b/QfhqWphI7BSi//vjA5yTZAJrNg2P42/
	gNS48Zed5aBqMGaWwZ/UvDvBZ8FXd2sQcawKSEVonuqGFeuF/GWjBq4sSGmFqFXRdKaEr6RYslA
	6poOSihcWpEf7LBYKLHPQ68CniFm7CS7nj7RkufJF+TWsrAzfX3bIW1leo3UAW7m3VtT1DHuZny
	thyJ5fQ6m/uNp9jpbqXHxnHeC0fvZk75g8D1Fvz8TKkOnZCYwxVo4aXBOqQFNZDdMAnmuT3AJql
	SrIkxuehe6k2ZvcoUdalcPymj0egycYpN8og08aKOrg448nB3u9gsVWpPcHZCUYQ9r8M7Bv5J6/
	uSbhm+mJWW9Ux9XQYIqlkDs4wluORlyglt7lwrcSnpByV/a0o0BHUZ9BWtJwznWm85KcBL0k2xj
	FCqqGd
X-Received: by 2002:a05:701a:cc9c:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1b62532bdaamr6184022c88.21.1797308278435; Mon, 14 Dec 2026
 20:17:58 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 20:17:57 -0800
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:17:57 -0800
X-Gm-Features: Aa3M54p8H1EbLFPxFIEixtMxGTZMhsEzdUiF0y2dmqyhteg0RaoJG5cHwSzm5xc
Message-ID: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
Subject: [PATCH] perf/core: drop oversized PERF_SAMPLE_RAW records
To: linux-perf-users@vger.kernel.org
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"

perf_event_header.size is a 16-bit field, but the size of a
PERF_SAMPLE_RAW record is added to data->dyn_size without checking
that the total still fits.  perf_prepare_header() truncates the size
when it stores it in the header, while perf_output_sample() writes
the full raw payload into the ring buffer.  The record no longer
matches its header: the ring buffer is advanced by the truncated
size and userspace consumers parse the payload as subsequent bogus
records.

In-tree, the raw payload only gets arbitrarily large through the BPF
perf_event_output() helper.  Its size argument is bounded by the
verifier to the memory region it points at, but not by the perf
sample size, so a BPF program with a large map value can overflow the
16-bit size.

Reject raw records larger than PERF_MAX_TRACE_SIZE in the helper.
Tracepoint raw records already use that limit, and the remaining
sample fields are either bounded or clamped against the header size,
so the sample stays representable.

As a safety net for raw records saved by other paths, drop an
already-saved raw payload when the sample would overflow the 16-bit
size.  This has to happen before the stack and AUX sample sizes are
computed, since those are clamped against the current header size.
The record is emitted with an empty raw field.

Fixes: a43eec304259 ("bpf: introduce bpf_perf_event_output() helper")
Assisted-by: LLM
Signed-off-by: Hanyang Zhou <JusticeUphold@gmail.com>
---
The overflow was reproduced on 5.15.0-198 with a CAP_BPF/CAP_PERFMON
program; the affected code paths are unchanged in current tip.  This
patch is compile-tested on v7.3.9: kernel/events/core.o and
kernel/trace/bpf_trace.o build cleanly with it applied.

The helper size limit is a behaviour change: a raw record larger than
PERF_MAX_TRACE_SIZE now fails with -E2BIG.  This matches the limit
enforced by perf_trace_buf_alloc() for tracepoint raw data, and can
be changed to a dedicated PERF_MAX_RAW_SIZE if you prefer.

Hanyang Zhou
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1421,6 +1421,20 @@
 	data->sample_flags |= PERF_SAMPLE_RAW;
 }

+static inline void perf_sample_clear_raw_data(struct perf_sample_data *data)
+{
+	struct perf_raw_record *raw = data->raw;
+	u64 size;
+
+	if (!raw)
+		return;
+
+	size = round_up((u64)raw->size + sizeof(u32), sizeof(u64));
+	data->dyn_size -= size;
+	data->dyn_size += sizeof(u64); /* empty raw record */
+	data->raw = NULL;
+}
+
 static inline bool has_branch_stack(struct perf_event *event)
 {
 	return event->attr.sample_type & PERF_SAMPLE_BRANCH_STACK;
diff --git a/kernel/events/core.c b/kernel/events/core.c
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8839,6 +8839,20 @@
 	return size;
 }

+static __always_inline void
+perf_sample_check_size(struct perf_event *event, struct perf_sample_data *data)
+{
+	if (unlikely(perf_sample_data_size(data, event) > U16_MAX)) {
+		perf_sample_clear_raw_data(data);
+		/*
+		 * If this still overflows, some other sample type has
+		 * exceeded the remaining space; the stack and AUX limits
+		 * should have prevented that.
+		 */
+		WARN_ON_ONCE(perf_sample_data_size(data, event) > U16_MAX);
+	}
+}
+
 void perf_prepare_sample(struct perf_sample_data *data,
 			 struct perf_event *event,
 			 struct pt_regs *regs)
@@ -8862,6 +8876,7 @@
 	if (filtered_sample_type == 0) {
 		/* Make sure it has the correct data->type for output */
 		data->type = event->attr.sample_type;
+		perf_sample_check_size(event, data);
 		return;
 	}

@@ -8881,6 +8896,13 @@
 		data->sample_flags |= PERF_SAMPLE_RAW;
 	}

+	/*
+	 * A raw record saved by the PMU (or BPF) can be large enough to
+	 * overflow the 16-bit header::size.  Drop it before the stack and
+	 * AUX sizes are computed from the header size.
+	 */
+	perf_sample_check_size(event, data);
+
 	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		data->br_stack = NULL;
 		data->dyn_size += sizeof(u64);
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -699,6 +699,9 @@
 	struct perf_sample_data *sd;
 	int nest_level, err;

+	if (unlikely(size > PERF_MAX_TRACE_SIZE))
+		return -E2BIG;
+
 	preempt_disable();
 	sds = this_cpu_ptr(&bpf_trace_sds);
 	nest_level = this_cpu_inc_return(bpf_trace_nest_level);
