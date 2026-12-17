Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550378;
	b=G89r4N2sJBGPo6t5B76D8c3aG2BBQctp6cyxEa99n24OWhPoanqcTvfm8pcdp5biAQ7V
	 fpLyTJG/mhvvQAw5OTMUdKcLKNj3Rx/vHea1dUrOrdthFvn44wqQRp+Hq3LtN4wmHxpUT
	 YWB63R0E3J0wyXI8OKayhKV+6uZ967nHlDa85qVa+E+JXrfCaHmAgH6E+cr2/Ia536AVI
	 /dWUG7ZUQbGLgLJKv4JdGCq/AaPwW0TbfqGKahYmVdr1yIfvcPpO+aTA3nAxIPmY8R0dZ
	 se/w46rVPdBMfF2Edw5IWHmSJA658BDDw0TQFhYkRKkT9tnmanV9tS86zLrbf68rxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zPv4w+tK9zJP0gS6e6mV0/EkOqpiL1eQe3MxXEqWEJU=;
	b=p/MRfMSU/cCvzXh6o7TJUGvjBfhpe/HD68DIMj1nK9Uulosc+m2lLIu/DiK1PmlhU+BR
	 fHNsvK7yQRRDMFVmEvXJO3xPh42DBJArslOu8f6/xPt55Xy8EsW5Y+brDXyS+eMxZEpqc
	 gTFzx6KvJKPcLdAWeggIM2tono34o9cnqgK1bBwG/iatkKDov+wjlj6ACdRNX0LPy18jK
	 X4JXxTIS4FpHguaQRKFCaMDnCLBUIYwpNjMozzEZMIY20X/EMS4oV8T2EG/Kkxqee7FyT
	 /P55ZqbtS8t5d5ToxBVfA72UBX4ThhzhbqQTyz/COMqLiwQWKz3S4hcb7lokW1EDoLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=efleMW1D;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97228606A6B3
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 23:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97228606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=efleMW1D
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57f046962e9so1153605b6e.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550375; x=1798155175; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPv4w+tK9zJP0gS6e6mV0/EkOqpiL1eQe3MxXEqWEJU=;
        b=efleMW1DfsWpHY/onHlezi1f3k6bcGhDgqTLtTzYcilCW3mFevLgrJi6pieYxWBv1W
         32zA5qb8XPIPvRNIN8nn6jlWDuVdBhQ6ypQ+ESR5XpW5B76YVD4THKw65Mrw1sakW4IJ
         hI1X3LGg+ns/YTESjyzxeei3bYtkaEssuSlWXCINJKuga4hWOl2VOcE9U/3LneREeXMY
         N1btATFYPtFlPIDMfk5zko6Xpc3F7Nb4ptkxoIRcES7JcY4U7LZKQSJu4bsQKEi70M8c
         MnPYQ3kof9lZt/Te1BNAOxkZc4QhRvBWQhgy3KddhpfKzOiaJ2M0t9plDQOeV3itH8/u
         wmJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550375; x=1798155175;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zPv4w+tK9zJP0gS6e6mV0/EkOqpiL1eQe3MxXEqWEJU=;
        b=gvQL/+uhvrYRwXDHTQ7YcKqn7XsAjjnSoGD0JQO+Sah20bGB5IeKW/mwr+oajtT7Ol
         k4nLWgVFPW/li7dlXBAbVxX68azsnsuHthznuOdmTrZBmPodnRQ+vCGT5Xd2qilJ/F6l
         O/y6D8D3dhvyEDA0Lf5uBFdGtpAwRTRqv8Hhpdj60kyqkrb9E+7/fbrp3ALynklEf1r3
         zz/HnFUb5YjlcuTUiNl36oVdAw5/04A8PZD3jVjw9rgC1OUP5J1BejY61qeb57xzyBN7
         mlRbtTbGrQYJxpoLp/fHi9/sWce2MZwEsmz32gTcXZMvsFDUsWDvH+TsOxmwFzTlYf05
         mWZA==
X-Forwarded-Encrypted: i=1; AL+hErH2fQsEUiUthWTHD9X378Y7nsesWzowGo8nxpNE+Uk3Zp/mnmoaR/jRBUBFxpWQzw7WbS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGte/fq24/JiTXhp3EALE4hvEhwC8aafTLT49+jj83+FJETSy0A
	cCZCb1YkXUgsUSq1ipHzuXwzqnIl/M7TBlVgGcVo1B0BtTsrAA9wfjW3REvN755v03YRYsAH6Mb
	vwOPwTpkuQw==
X-Received: from jabgn24.prod.google.com ([2002:a05:6638:2c18:b0:61c:b6b7:f372])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a28:b0:4fa:8d48:3a6a
 with SMTP id 5614622812f47-58272976e91mr2818171b6e.18.1797550375304; Thu, 17
 Dec 2026 15:32:55 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:56 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <9e7847d80bd7df382289951d8ef34c08a35f1276.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 27/36] selftests/bpf: Enable CONFIG_PSI
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	JP Kobryn <inwardvessel@gmail.com>, Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

From: JP Kobryn <inwardvessel@gmail.com>

Include CONFIG_PSI to allow dependent tests to build.

Suggested-by: Song Liu <song@kernel.org>
Signed-off-by: JP Kobryn <inwardvessel@gmail.com>
Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Standardized subject prefix.

v3: https://lore.kernel.org/all/20260127024421.494929-17-roman.gushchin@linux.dev/
---
 tools/testing/selftests/bpf/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index fcf6d71287a9..6ed35468e892 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -124,6 +124,7 @@ CONFIG_IP6_NF_IPTABLES=y
 CONFIG_IP6_NF_FILTER=y
 CONFIG_NF_NAT=y
 CONFIG_PACKET=y
+CONFIG_PSI=y
 CONFIG_RC_CORE=y
 CONFIG_SAMPLES=y
 CONFIG_SAMPLE_LIVEPATCH=m
-- 
2.98.0.rc1.299.g237ac43ce3-goog

