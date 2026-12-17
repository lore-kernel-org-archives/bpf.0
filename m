Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514871;
	b=ucgrol26Os/RTJfK2nu+SSd1mDHEQa1tvaBHcmWjkx0x2uNkpHyw82qCEuxqVN3yShm+
	 gZxypkxr7AY54Z4ZPivyNc/+nJKoFJznnljSuBpZE36JpuplGvfy6q7NyVXrEtv8+CS0H
	 Rg62MucFvxniw7cbxu24LjY7Yp9AoDOcPpM6NlV0zy3fbplB/WaPcViuz0c1rcHErmWK7
	 FYD+tVL86UjWUz0+zSidSkoTIsLpwVLC9ErGGBqfJNCrtvKyUwEmczeHEZ/U/FB71MDa4
	 a53TQV6MCPtSi6qnn/oow+LtbqLIO1scYINXheUSL4EI/dZTwPtYlx29uNF8AznkzHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YbHFyJfohemSg8QpFwhUWXBCCvJ9KHXFEykPED4wE1o=;
	b=T2Dd1DugPGKvaO5JXy3Q+B5Ifixsi/AKah/HgePFWh96qHIIKIVxHd2mcNVvVlI1n/P5
	 ZhJJP04N2LhGPQQRqB8KrZRN5Qt9wiB0aMo/5JDJB+VcABBio9S4fUcfripN2C+IK8Jwa
	 HfQ1D1/TWKvD9z5odDsrEf3CBhroX5Dp92Eg0VYqRoC9Jwuely8okZdMg+JyQ64uWzzWL
	 mli7FF+n/m0TisBK3EhTlAw8heFTK0TpeJ2AtQAr4W0ushaDZz1T+IiFjv7hpNnKlctVr
	 Tj2XzVqhrrtybupWguWGioIc60Q/bRt2sXQwEYXBVrlWP14rVVK7pWVmd3xzRhc+C3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OUl7hUFN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5324C606A69A
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5324C606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OUl7hUFN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so4997925e9.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514868; x=1798119668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbHFyJfohemSg8QpFwhUWXBCCvJ9KHXFEykPED4wE1o=;
        b=OUl7hUFNrp+RaQu5GBP+kbsr1CYDh6KIvZmXH15MdfvxBuK0hfok0Yw0ARP5s3M+ap
         5ZefOY0suCN9l/7bJRHU91o2FTkXn9WsABxo8ExSqb0XDMrZsY6gUpnGwJz3mCSf1hyB
         ELmT3E1kI7AyDhKsslqp4IK6BgmVT1CXIexZ8cNPjNImvhEJZDxw6CcORGhzJPlcMMee
         uZpYZgbrwTDw9NulfhG7ahN+793c+I7B99XFpJ8FiKq56TOtjOtx8nYEwd/uvfYy/jPI
         XVj3kfXNjY9wxUIBOiT+R03eBst6VxFjCOQTUFF55AboNvE/kgZKGHGhRmBY42Iy/400
         K1cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514868; x=1798119668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbHFyJfohemSg8QpFwhUWXBCCvJ9KHXFEykPED4wE1o=;
        b=UL4kJ4qqSq7VoHk9MYSHTvjdYVFj1zxfpbbn2uRV7z0yYFpfmHhP3ekYxPqC1du4I2
         xhojkV6HlGVfjkuBZ+exs5Cf5gUp6p+V6bO2p1DPRWoeQow2L1ksdmkkxufcGmAoYzJO
         XxA610VnfHLzEIoAxKQpoALxSpg7elLimiP+JdFtuK+3LDftSOYQ+RczOAl5lGaruwez
         uRtOJOPLJQ//o84lFPAhWVrRCeTpb5iR3Kq8yDgE/caoZAm2jIwyCDR+wEcpj7sSEmCP
         Mgl1hwwlSJLFdFjeSBxVmNKGOMpDIZ10RmNbJQ71s4z8SMtq78KfZk+t5U7NIbgEBBwy
         6jKA==
X-Gm-Message-State: AB4q+uGas1SX5meStLyn1qJpcjhWyDxQiuGGg4jbd6+0J1fHMwE53gIo
	38lD0IlJFegsy4l7tyY/ejmKLsl0jo6RYiyG55CalhmAkL/WM2DoowaYiLpkaLPjTVBUmROySrE
	SrD92
X-Gm-Gg: AZFdTZcG/4wy9OvuQntW6xAmTANVuors+mTHNlHCsJFC1IqeR9u/L2E8oL8YXaUIVtr
	KFqDUx2MRBztim+8YuESELEUfFBqM98CQWan3Z4DbAyYi7V1/nVBVHGg6xzh1QcGQQJGi2IbCgG
	UDxjZMyAlJIMTDvx72nblt3ftJZDCoGjGrJQrMlZ+0KKwOKAV63NA+UXB01ltKJQ1bem6dYCl7N
	zO95CWkoBPn2vK4LfaLnbA5MZUNXepHUoXAX3KZZPE6yCXOw0tPJA9N617UUohLt3pxBa4ExDwh
	y/iIo9UaUaKLxW13ehkOeZGWjtw2Vf8+TslTF7jwOyZnpi8rU4JyaU0AZJ/TmTuCsSfly2KtRlq
	lJbEKJpnyHh81VI4k7/srvlEdv7T00RzSS/F1Ixed2q+m63so8zv/4yoNwQ3+wOH2ESiawA327h
	SPpVmfSY1qqZIW9Czjf6XSl/pygXcbygHWwwo7tVG6KSJHNmbU+vha84fikGmx1TXAcQvl+w4qy
	c0fmyPp56yck1lVUWr20ZjnxuVhxnj7TNxE3NMuBGaZelBFx/8qZQpoUWm3tmnyKawEywyLZugT
	ZfAAI22osgWvRp0UU5HqA6OaC9QEIU807wVQ0t8P2uiGHMreJMfrwW+rbSfCXTBc0aQycuM1
X-Received: by 2002:a05:600d:82d0:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd9e0fb8cdmr35000055e9.33.1797514868332;
        Thu, 17 Dec 2026 05:41:08 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bd8977c55dsm219848175e9.3.2026.12.17.05.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:07 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 03/12] bpf: skip unload events for programs that were never published
Date: Thu, 17 Dec 2026 15:40:53 +0200
Message-ID: <20261217134102.1002987-4-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

Programs created inside the kernel without going through BPF_PROG_LOAD
never get an ID and never emit a PERF_BPF_EVENT_PROG_LOAD record or a
load audit message. Releasing one through bpf_prog_put() still emits an
unload record with ID zero.

This is needed for XDP multi links, which install an internal wrapper
program in drivers that hold and release it with bpf_prog_put(), so
every chain teardown would log a bogus "prog-id=0 op=UNLOAD" audit
record and unregister a perf ksymbol for the wrapper's runner.

Only emit the unload notifications for programs that have an ID.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - No Fixes: tag for commit 69fd337a975c ("bpf: per-cgroup lsm
   flavor"). The ID-less cgroup LSM shim gets the same benefit, but
   this is deliberately not tagged as a fix.
---
 kernel/bpf/syscall.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 6d1045593e66..d6ba137eccb4 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -2521,8 +2521,10 @@ static void bpf_prog_put_deferred(struct work_struct *work)
 
 	aux = container_of(work, struct bpf_prog_aux, work);
 	prog = aux->prog;
-	perf_event_bpf_event(prog, PERF_BPF_EVENT_PROG_UNLOAD, 0);
-	bpf_audit_prog(prog, BPF_AUDIT_UNLOAD);
+	if (prog->aux->id) {
+		perf_event_bpf_event(prog, PERF_BPF_EVENT_PROG_UNLOAD, 0);
+		bpf_audit_prog(prog, BPF_AUDIT_UNLOAD);
+	}
 	bpf_prog_free_id(prog);
 	__bpf_prog_put_noref(prog, true);
 }
-- 
2.47.3

