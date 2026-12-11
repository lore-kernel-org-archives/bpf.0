Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992504;
	b=JRHoAF2h7wakngFHl+ga7tLOUBSvMFekKxHz0w587pBQURSRJrQNxFb68hCJtu7lCIYD
	 6XjepI1x/8FdoKYEs7lI8MhSUmsMeEYzcVsZYSPqzN+2uUvVcEuh182mh3G5Wh8lInTaT
	 emVjAlB/4B9sveb9liFsUj78Y5p+6HSOjSSnFCOIAqvgjzQm7lbvmdq9JDWX2zo6jSC5D
	 yYFGvy/Slvap78o62F9uax0vYykxpZOJSrLjJ5rv9uBxH0x8xXDDolp0x4Iqu2ETmxXdH
	 px5b4m6kyGdQI44Lqscruk3TcH2mZQWFcokL7dlaTdAmOtL+7rY3hN27+/XfWikCbjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dtt8A62stN1EFNtHwjS4Iw56MldG2yjDwWmtGd04wRc=;
	b=AgmVDJ3md8VCSa95U561l9L8dwA5ZbHYyrV6wDCB0toXkItlk3C1Ik7g5+IKsGFOMz7a
	 pbHXm9mzWMIZMouGaqUOpzXgypULpAW3cOgQpXBQt3tCDmE+gOU3XsdlYfLl8dBvl4uAb
	 c6YB0zpu1nE++4o0LCXYKfu05LRKv8zWtV3MxZMJSJdKfKFyJ4VheNe9m8q94Q5JEDYX0
	 5A+fic2Jprd834vvWhyFkmdeMjhYYVULGr3VHvHfDqxXA8FOb3HQIxNuOxHCW/V4X3kV0
	 quT19JHMQQiraMXz9F6kRsbIjD9LHk2pih5dNhUQjbfCdLx3OC+94D96kEQbN9A2LtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=e1v5TjaY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0419E606A69A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0419E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=e1v5TjaY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so10221745e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992502; x=1797597302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dtt8A62stN1EFNtHwjS4Iw56MldG2yjDwWmtGd04wRc=;
        b=e1v5TjaYZC/PWICdNhk2bIbsD+awAUF70CmFDIRr42BR9RCNG2RV8oPcQH1fBeBfoM
         2vdzxePKs0mtSTtegSntTJ4KVrePZJliRHqAfQEO/UP7f7YRJKXNSQ1my7BFcGUrXA5I
         n031utMTr5FBrxMXyn0CQweTnowjxoAC4k1Z1VE46BdRxfFtULDlRoPAFpGrwwQKmRKE
         93CYDRboebFwl+Bv8fcDKEYkgz7/efPBW+LDRdS7qhK0KeawB41DH/jA9XQDJnFWfkfu
         inajPWvbQIbZBGrzcBhfhdqhY+8jh5xw10cPfAW6Zihmvckd0phNSU/gYmBxeo1uBf/0
         PERw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992502; x=1797597302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dtt8A62stN1EFNtHwjS4Iw56MldG2yjDwWmtGd04wRc=;
        b=mqefF1r/bChe5N2Fdx4RY/0D4aIoJ2/T641Di2IV0aRhi4gUXTRoX6TFT+OjfK5ZNN
         fWqYosb4z0b6EQrFTL4DWoHYPjR9jvmtyE59GauA9E7Kp/h/D7dD34qkP/nlKNzCb8Nm
         g2prxKPkfEs/eocZ8htyJIL8ADfFsdyVmVy35ngp8EaXeaz7AKJtJiESFm2uWUFa34aA
         MlpBjADxJoyer/W/sYga2eM4oNUsEGXKtyPtaPjtDBXvTGh6KMDf1jgsep3rOzP32det
         LXFVn60kPMMMXmKYQdxn/hWnhUlQ6W/vnFCMwx9fbmQk5O87AqVlue9evo8fM6GgZYUx
         QgTQ==
X-Gm-Message-State: APuU4Z9UTceOocNcuICYSivzZWKBkRGGB8caoEySaz+f7wBWwvUTfgEa
	qMOJLX4AKccXgDbbbzrbyW9hAHrsKA3Po/JM+PEl0YgD+keeQTOgnT2Fpi3/DsO1U1vn2w5pAE/
	YjyzbtO8=
X-Gm-Gg: AZFdTZdkoScj6GIagAlyT3cUWp7dos28XnF16rV8tPt0ThGqwNxLKe5owrYbXJMPmkc
	NXxwGX9w2FWtSj+7z0GQK4pLP84YUsDLoNE/NKw5DzLBcGtsXvk5eejfQjeQOTn9QLjTDLenYUX
	ro1nnjrHFi9dft9wD3nuxGlI6pmBBJCbC5fPnCrnMYoqS6xxml3aPVH8ED55cedkSO4ewaC7Fjj
	mDYtPYRFL3bkUG1NMP1NHltKR4eUQv+8n0y54vNcMgIvYxQJJb2FeoOa5DP6hwm12LFAdW+ewN+
	8IqYZ8Bl+IahMUXdhlB/S6qQEKNWnJji+C3CZ7TPkqVjqDLKwX8QOUKXfw2CBlD+UXlPiCAd3+s
	jizvgqQQhZ10Yx/sFTmTIqXuiLJGrkZxm600kFepJpeKsWDbIyp0kgKbH8kIv8C9mdTkIkfpL/A
	NfqvOJH2h+/Wwi+miCGTXYC3EVje/cKQrZNqXeZTPnrnwjM9h2/GWtGmBd2nfuNFJYCZoajffnv
	AWpRNO7pCVwS4eLiLHbx4ckLru/aVEC1tm315uN4IX54TiiJfbA9pcem6JN4YcRezXR0EVy6sj0
	COjMqudqjpI4LA6DKMwKPGLdj+HWg3OVAy8Teyzs+9FbZun948A=
X-Received: by 2002:a05:600c:8b6c:b0:4bc:2439:4d7 with SMTP id 5b1f17b1804b1-4bc27a31ecamr51264265e9.29.1796992502482;
        Fri, 11 Dec 2026 04:35:02 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e341e7af27sm4731074f8f.26.2026.12.11.04.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:01 -0800 (PST)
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
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 03/15] bpf: skip unload events for programs that were never published
Date: Fri, 11 Dec 2026 14:30:32 +0200
Message-ID: <20261211123044.4037985-4-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

Only emit the unload notifications for programs that have an ID. This
lets a kernel-created program be refcounted by drivers like any other
program without producing unmatched unload events.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - No Fixes: tag for commit 69fd337a975c ("bpf: per-cgroup lsm
   flavor"). The ID-less cgroup LSM shim gets the same benefit, but
   this is deliberately not tagged as a fix.

 kernel/bpf/syscall.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c3dd4b..0ffed7345e68 100644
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

