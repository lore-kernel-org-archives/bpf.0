Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371926;
	b=lyp6qaFbtp9Lgam7zS7ZHgSCdr2mZZMJ3HBfms5wca/Vpu56y1CUJxxBLAr+J+suRozk
	 hr6BGtbP2f8lzM8dSoc8K+DX3l5MWdDVqd/zxzhSBIkdPAQNh3kIwE53y4LcsHACdH4F7
	 wDu+4o865d4VOEs2MfqRDUBF9Ntlmpma7AydNpmYWcnhqDy5FmrZR9YtHoUnVpUeSddVB
	 Kn5svOGsbIvGpsrNDJExgiC9cCPqAwRbZMZ9X5C8YPXSiwYo/RoAQn/baoG8WdZiiKly5
	 pCc3WtvMgEGTxmUXbNd8sTtGrWYyeNldoOy4TqQVC6bCKFIxXVti4jy6WsMkc6GT+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XzHKWIcuj6/J7ccSBD297C2goJvU5PhH7a+pt+fvPyE=;
	b=GUCNaDOVVOY31OyoqI/sT3EIURjNzxDcaf6Vcy68CV59pt3we4BDbCoOo33oDkcEUbh2
	 mU5R1I1XDlqmRZPo+p35qrNG339WVBqekeVS2PexU8p7Dpu+/RHgYzB8F3TiwvfxL3AzB
	 zYB5iHyTEYfoqwImJuvvnKiyE4zEISEWPvdOmXYTm3984K7ZrVkP1CG31tO90jZy0KjFG
	 bBpG4iNCq83SnKLMOR1wlFoV6RJV4s2yyQkR6zk2W0CsKyv3S6b1Pq/yk1tKJD0ZzplFn
	 ymhsfV37Qm/liIcr6lrb7dKrDXwcwE3CMpqHUFxU81QQxbHbrmXbkubspH19d1++JwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALMHJh0m;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F99A606A329
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F99A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ALMHJh0m
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b471f641e1so15101461fa.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 13:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371925; x=1797976725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XzHKWIcuj6/J7ccSBD297C2goJvU5PhH7a+pt+fvPyE=;
        b=ALMHJh0mbmn1OZq2B2MDh0217Sq8iIJ1FJhpJT1KYOUJX/E200HbrpROKAN1vbx7rG
         0Cws18WFwaDcjwwjzBAQtPpVAwJ1jAIoaMVBUYWtAIbwTQBkZ2rieEPTf2k9ndj2Vxvd
         cJjO1WyH/7bypYcHD45NW/tcUsB11qKqU9eJHpVjDj6NShHIkRao22gUpODeQHtdgSl2
         aEi5jvEx6a69UNIZX9CFTQdICsKQll3tCsWBdwYR083BKjEdvj1tvpRJX4+pGwiYqfyD
         x+t/D1WYNCTPhMc6/npu9dKvspqtXqxXRKwNsw7kvI+Gbrs9IaxiCcysetgkPhfsyO6+
         fkBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371925; x=1797976725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XzHKWIcuj6/J7ccSBD297C2goJvU5PhH7a+pt+fvPyE=;
        b=lEW0Y4IbENOUBJ9QCc5/MqXLg78fSE/i4xRj7jK67upKuqUOzdIvSA9PzDICsuMOOj
         jmoZLvAuF44azft82qfI+TNQEiVoEeXsvTGrjvdpqnLi6YPWCijKcUopwQPz2xE3hgVU
         Qm5gjCliYzxojUKYS93SQgpzn0yt2+h8mjg/VmWUdtW2YTWAWqOEPFbVI/NF1ifEoEO5
         sbwfHAF6EN+mYm+nW6enur7J3naUJw81Mczy20mLHcKJZPoD6k37w1Ipgu/LEJ0OxS3t
         FHLEwsYQTe4AA2wVnWVAU8eaCW15WranLuhRrwyNv1NslPgo89xMag1+wbhJQKhVCjkt
         kYcw==
X-Forwarded-Encrypted: i=1; AL+hErHUfp1Ydv1IIPKGNNPfZGwNhrB4w7TbpQC7U8kuBuidaOnncw+1dlPQNvt2UQh03J1UBCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSxZDg1GlhL5BMZerKJ5eGAn4HhMBXiQRUfV5HOvDpvWr70dfd
	VxIz2XnrrWLexK1tWR5otxcztLDIrRBgPDRlZMiz4mz4yRR0l0hNX5xH
X-Gm-Gg: AZFdTZfuuZosEcJS3+MPTi3R0fg4okj1gnjTHCp4yFEkOSog+4ogDyibyu2bA4FSqev
	AQZiJxrAxhh1nSO26BRSqk19IrhSmY8cCo4pSdkT6Iz0O17gp2qA3R2KafrP3AuRWEHVwQ/7MOT
	6C2p2yw7yL7r+Ds/o1/adJmKGAxWLGtRIjVs9g8FTF0nQeV/CHW9cA54m0MbHXpo+tc14YI6Oeo
	q4KJZHyEpsqVWE1+I5d/PWnrYn8tA8xDXGkTVBe9FKo07U15Co+oBIx7XT0abtgsWQMCpTr/+tW
	zmYitTx6yEBQOfpujLvzklMRhHVFofzBnWQENktytivU+/CXqHqJCsItMHYcjXzuIoeNCrUTrd7
	p2ub+lYQpCPmFHJ3TLMr0rLyrolltASw9zaRoswFXDeel3i6HSD7MS6PJt6775oTx5y+s6wWboc
	1FoepFOCYR6p+JTk1BJ7666Sw9V1YRHjfTb5fkxjSfMzYoxoxHUDl+PUXaK2ZhMHO/v2u5C+BQl
	8iEbfPWJSJTHTbkunHbowSoxSQGtz9/u151qfwHrYB7Lb7zbwDXL6OkPDHhChXF1XQ5Q4bsxcoN
	c4O3fAhOteAU5R2AjQtr/xsaWfJ1hqhX+sb/IhDVg56BOGZthzRFreSaVjhU5Y0FIiRp1mwDmBC
	8Blwbd9CCTfhtpacJlrMyy1oy5zVg/ZOyuEBRdFxP/2c=
X-Received: by 2002:a05:651c:902:b0:3b0:318e:2c92 with SMTP id 38308e7fff4ca-3ba052869b9mr346371fa.3.1797371924369;
        Tue, 15 Dec 2026 13:58:44 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:44 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next 1/3] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Tue, 15 Dec 2026 22:58:33 +0100
Message-ID: <20261215215837.43356-2-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215215837.43356-1-od.bjerke@gmail.com>
References: <20261215215837.43356-1-od.bjerke@gmail.com>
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

Since commit 46ba0e49b642 ("bpf: fix multi-uprobe PID filtering logic"),
uprobe_multi_link_filter() accepts an mm only if it's that of
link->task, the thread group leader. The leader can exit before the rest
of the process, for example when main() calls pthread_exit(), or when
another thread calls execve(). Its ->mm is NULL from then on, so the
filter rejects the target's mm too, and the target gets no new
breakpoints, whether on attach or in new mappings.

Compare with the mm of the first thread that still has one, as Oleg
suggested in [1].

[1] https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/

Fixes: 46ba0e49b642 ("bpf: fix multi-uprobe PID filtering logic")
Suggested-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---

Notes:
    Oleg's sketch in [1] declares mm inside the loop, shadowing the
    parameter, so it compares t->mm with itself. Hence t_mm.

 kernel/trace/bpf_trace.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c3727320..a098307c63e1 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3195,9 +3195,26 @@ static bool
 uprobe_multi_link_filter(struct uprobe_consumer *con, struct mm_struct *mm)
 {
 	struct bpf_uprobe *uprobe;
+	struct task_struct *t;
+	bool ret = false;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
-	return uprobe->link->task->mm == mm;
+
+	/*
+	 * link->task is the leader, which can exit before the rest of the
+	 * process does. Its ->mm is gone then, so take the first one left.
+	 */
+	rcu_read_lock();
+	for_each_thread(uprobe->link->task, t) {
+		struct mm_struct *t_mm = READ_ONCE(t->mm);
+
+		if (t_mm) {
+			ret = t_mm == mm;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return ret;
 }
 
 static int
-- 
2.50.1 (Apple Git-155)

