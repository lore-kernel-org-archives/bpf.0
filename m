Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000207;
	b=qOKki+JYErQU8nmw15mVLHVzb1WYg8iQIVrmdVerEqex5SSHHlThN9xUCNzBHO3DSfuN
	 RpFvnrC+7BWvgtgzG9wyOV8HBcv5LJf4yUNs1G6PhUgH/3YYY3aaVS519IqJnYyRd/3AA
	 53TJ+zjXiY9XdDT9XdNsltyQnrCpcfOsEcHozLey032k3fB5wmBYxt3KMkSmoh7rV0C7G
	 VYz4SRYTq0XceDABUw5Gt8h6mnuh0XjzPDzkwX58IALfbTJLPsspEk5psEteuF6gvIta2
	 ROTR/O6uayyO2wJw2nN1DO6KXke3/x8TDcJ4AJkBnUUrgSTkUv2nxFrgccycYHxHtdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000207;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=8yN1hOaR5Td/yGKrNntwz184ItjUq23y1eypJJEecpI=;
	b=YsPR8c1lVCWfmq2FOL1eXp2uS2VzPs9x9fFOfwN5KHl7wg1nMXFwH5FtTdSJcSPeQRtz
	 uZcU4ZPBJKwctSN+kfm/gAnuy2WyPfKm1S7YQOEgZnHU3IvM0d8ZotFLFsO4D4xO4CQM8
	 3NFYAvgV50pXjTM52ZAbVGm4tyzcqSTQR+1MD5fAYujDjI79MOCaho/tXl+sk0idXgS1M
	 xDOP5ve0ZYKjizQFL1fuz7Zdv0tRZ3drasMXNx+lX1vpFOsFhdovZkJwP3SROdXzDvq8+
	 OIh2EP4zP5aOnBBNa34sl0C8xqkf6K92a+5MbKztquMqejVOEKgqq3EAqAfcVMwOcng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="e/AYFnQV";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89A7606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 14:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e/AYFnQV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797000206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8yN1hOaR5Td/yGKrNntwz184ItjUq23y1eypJJEecpI=;
	b=e/AYFnQVAFeub+2YciZfJyiAflLzIu2Cr1pS7q9uBR8yPPMnBxZ69ieAwSIT70nRp7MCUR
	S4zXZKFcFF/TCIXespdEa8+uq2pFHBn4WWB7nAmXV+ymZ8yEOc2nIa+fegoi8J/QJ6Lg8h
	IniMM0nC6gtL91sdFuIXdMePrLuLtBI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-695-LENvTT7DMeOXSiO4DCuk6g-1; Fri,
 11 Dec 2026 14:43:19 +0000
X-MC-Unique: LENvTT7DMeOXSiO4DCuk6g-1
X-Mimecast-MFC-AGG-ID: LENvTT7DMeOXSiO4DCuk6g_1797000196
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5E99E1956044;
	Fri, 11 Dec 2026 14:43:16 +0000 (UTC)
Received: from vmalik-thinkpadx1carbongen11.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 91DCB30002C9;
	Fri, 11 Dec 2026 14:43:08 +0000 (UTC)
From: Viktor Malik <vmalik@redhat.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Tomas Glozar <tglozar@redhat.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Viktor Malik <vmalik@redhat.com>
Subject: [PATCH bpf-next v2 1/4] bpf: Track unprivileged classic BPF programs
Date: Fri, 11 Dec 2026 15:42:53 +0100
Message-ID: <78a0a223ba8f05956d2db8fb56caf52e5298f7ba.1796999810.git.vmalik@redhat.com>
In-Reply-To: <cover.1796999810.git.vmalik@redhat.com>
References: <cover.1796999810.git.vmalik@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Add new unpriv_cbpf flag to struct bpf_prog and set it when the prog is
a classic BPF program loaded by an unprivileged user.

Signed-off-by: Viktor Malik <vmalik@redhat.com>
---
 include/linux/bpf.h | 3 ++-
 net/core/filter.c   | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index f475e4fe0aca..d2c4e46ef504 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2106,7 +2106,8 @@ struct bpf_prog {
 				call_session_cookie:1, /* Do we call bpf_session_cookie() */
 				tstamp_type_access:1, /* Accessed __sk_buff->tstamp_type */
 				sleepable:1,	/* BPF program is sleepable */
-				percpu_state:1; /* Runs must not overlap on a CPU */
+				percpu_state:1,	/* Runs must not overlap on a CPU */
+				unpriv_cbpf:1;	/* Classic BPF loaded by an unprivileged user */
 	enum bpf_prog_type	type;		/* Type of BPF program */
 	enum bpf_attach_type	expected_attach_type; /* For some prog types */
 	u32			len;		/* Number of filter blocks */
diff --git a/net/core/filter.c b/net/core/filter.c
index b87e99ec7441..ba310b75c6fd 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -1370,6 +1370,9 @@ static struct bpf_prog *bpf_prepare_filter(struct bpf_prog *fp,
 	if (!fp->jited)
 		fp = bpf_migrate_filter(fp);
 
+	if (!IS_ERR(fp))
+		fp->unpriv_cbpf = !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN);
+
 	return fp;
 }
 
-- 
2.56.1

