Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212471;
	b=yKN4ScOWTS3PPejGRiO82+e6mStWyFYrGtMY1LlXtwQewgEgbkZoyKWf6mREFoowjQUH
	 3EO0PlEUgjvEIdnZx+quhzfv/58hgJ8EhP868232uGXD9Xh6YPnZj545rFkeEj/h/uomS
	 1vpcXxxcTUSqFo3gT+MGIDYO3CeWgMpacSYw5IMCuoQ0r5Yha7HtTlz949PRo1z2AkGnw
	 vPNNsuF5ukMqb9llhtMuua7eFGlxKDbzFNZbN6A+ptgWMD/jYbjb43qXOF4vDodAgWuWH
	 j/eHuoK9HMO40qmgUB19OSkSKeVLxstT+WJyw93jp8OJd2WaI1uWuzKzPdCV+05G8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wf7jIwRc1/JV+TbpLRDzasLO010Lf2vtEhwojjrpmh0=;
	b=VW5LyfZ6p4tOeVfwMkX1wInS9/kB5Edd4NdUsH44gjRzqb49DSRnXNsn5ERYUfYbR5KN
	 4LPslXxeqU5Xg0k453MAhn216BBxCxJVn5PLvq2UGSXpNUCVHKLQvDncc1L83MtkooXmN
	 20bppLI32xfW8l+BWO1PoU5Z+D6lhhXEM5q+A/mfYS8aqnmo6csZcHAsso+gLS22x67TC
	 pZSMxrsvs1tz2/DbuyJmJydFquMjFzMQlhRX3pDtunYrhF5NATEpsCYr3PsH9gf+eqI7w
	 RlUP17OM3epUdJRUNZ1al93n0CyjbNM6k271WhSMFg0e5fpUWEtGKHMVGrNeW5pBvFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Ix+N2N6r;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCCD606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 15:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Ix+N2N6r
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2633012f8f.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 07:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798212469; x=1798817269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wf7jIwRc1/JV+TbpLRDzasLO010Lf2vtEhwojjrpmh0=;
        b=Ix+N2N6r4eVzL96Rvqu0bbI3SXlNDd30YIKf0hGdjUbgSLM4cYR+RRz87vWwSmbx65
         /Y0JDRG9OyeVaUFyWiRdReWqs5OIoAJQ4Sk+UczWCMnoGzMnJQtfHTmSGugrh5f1Oie+
         /QfyXj2Dr490KRotCWEwRDvbAtVtqFipZH6ZiivcU7JtxtrMfIlfwSLePR1HBQ2Mp6wc
         XJkXbnNCjBL7RRlcOC9BbZv8wW5itnZWQ3YMzS/R23RLB/8j5u4k2DEDk3ocA+WSIIyA
         jCaQAfitSbNJXtE0ghrzuizi99ty+ygPr6P2vFBVPhJK4ITUVbZ+KIFW59EOau4R9LQS
         FNzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212469; x=1798817269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wf7jIwRc1/JV+TbpLRDzasLO010Lf2vtEhwojjrpmh0=;
        b=Nkg6lAeqW+8x5lxzOa/SUIfijm3AFCRlONGpo2pddnrgL48zabrgufnL9hYJ1/QFVz
         r73j6V/owATyuJPF2tGKWRpzH05oTB7F5GCTBJBpOW5/RtA+VwhEbZr3vuqk+Jwn47CS
         +a9AJuyKz+VeY3NEvTNOdrX6cTm8q0hmMGNmESDdZtpPOauf35iAUnwrlvuPsxwgm+Vw
         iE9oQF7I8rQ1E9BPBqx+humhCdSUxcEz0smqeFxkmJbqE9Q2KLdnCaRTpEBftHkZDcsH
         tz3BSyCwpT2vWEX9mHlZnlsZeSycriOolofjdZVXQNdQwbsZ6h3Ad5oaI0kcJudze216
         iH/w==
X-Gm-Message-State: AB4q+uHcKW7Gi2nuZkx0c/08Qv0L8d+436M+DScKDgflfZDhJTQSkulW
	WpBMdHZGTqTCUlVZyhZKAgZvbGMqR08OHZ8kHe21FsrCvsEgG30mkhhyDWuACf3SVc9N
X-Gm-Gg: AZFdTZcJekyWh01TZsNFlldrhtkeuP+8/0eTbnbanr/xfMgBPfvYhLBgbA412KiQtDz
	GLT8ZQp6UG86OVYF/g+clmaro/XHdMxleilD9VpowDLXgiWaYFTHsngkXiVXvtR48CiLedyxxHF
	PoNv7KOCFkguCsOy9GSOO8kDCHpt9qZkX36aDeCGmDys6ftoPJE5yqj2aLy1D+UG0dMNM5qcgjY
	p8U5SrnQXLoJ7NzEsCG2lZyKnQFo9XjCbbF+JvugVPJAyOlj7hKOh7tVGLgsz9QWP9ApknzQBQa
	cMOus0HQhHYG2geaNziA6EEOtFybTO5HvZrX1n3dLFMnjchPNhl7sGJs6RzyljGaamUVDIJSsnl
	qwJjpDa7y3Q+y98TTKj+ymVRfRFz2Oy1ikVPHEpLJDVd2TgGiBTTQ55mGBK5eI4JMXwabaBOWUQ
	40ydDigSIny3bY18+/IdsAAo2TwTEC5tRh5T1/PE7V5TLVYoDGpj0hDmpna7Oi2OUC/HVU9SQL3
	okM8BPVEAwtZ7Mluux/hE1mrv5Jq51awqLM4XZ35+qDq91sCoxqYw+uAAGzVWlbaENEZ3AsOIpi
	oVsXGRG+bncVq9Axovb/ufNi6dzmRCLZriqeW3HX8qjqDC9EUM1dQ/F/JN7PdVLD/RgAZVAU5Z2
	1pOMBAmIwEF5dKEmBNnM2Lck4fPR1Ts2nLICh106YJD7vxDgzqmnhjB1/bs8krdmeEtu7oOzFmF
	XbBmyWMaDxzQlKK/TQMnFEQdDklWKuBVukz4VvZwGbECxeijGYRQsk5R7sgS3IDF8=
X-Received: by 2002:a5d:5d81:0:b0:4ef:b21f:b245 with SMTP id ffacd0b85a97d-4effe8c376cmr23363425f8f.19.1798212468672;
        Fri, 25 Dec 2026 07:27:48 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm21234575f8f.55.2026.12.25.07.27.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 07:27:48 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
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
	martin.lau@kernel.org,
	mason@kernel.org
Subject: Re: [PATCH bpf-next 14/15] selftests/bpf: Test sizes and loops that depend on the packet length
Date: Fri, 25 Dec 2026 16:27:46 +0100
Message-ID: <20261225152746.36653-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <a6baf47fc90a8aa40e05ec80aa82a16920b8d3e29b2998c1dd2dc3759802961b@mail.kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-15-sebastian@sebastiandrazsky.com> <a6baf47fc90a8aa40e05ec80aa82a16920b8d3e29b2998c1dd2dc3759802961b@mail.kernel.org>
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

On Fri, 25 Dec 2026, bot+bpf-ci@kernel.org wrote:
> That means the test would pass with or without the rule it is named for.

Yes. It needed a packet of at least one byte, and the jump does not show
that in either case. In v2 only the jump that must not count could prove
the access:

	p = data + off - 3;
	if (p > data_end)
		goto out;
	if (off < 4)
		goto out;
	/* an access to the first off - 3 bytes */

Here p can be before the packet at the first test. A kernel without the
rule loads this program, so the test fails there. In v1 only
before_packet_wraps_bad in verifier_pkt_args.c noticed that. The new test
before_packet_test_first has the two tests the other way round. That is
correct, and it loads.

> Should
> that last item be dropped from the comment?

Yes, v2 does not have it.
