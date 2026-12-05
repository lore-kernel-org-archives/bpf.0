Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484317;
	b=IjoyIoN9zKngB/CSgznHVay2u5Kp+4iavnl7TXwclpUPPMXycKKLvqMNje+R60W/I6gu
	 JIGf0lQr/jaZz1p/IGrRkByhpf2Q70jM+fA3weiE7Pmwf9OmCVFzFJ0NrcX2v7dqZ9GBI
	 We7zvvoZSRRvXH1yZJ7WVzb61ztg3RwpkrL/qeJ3RzUEyGGicX4nI+cgU9hk+e8WZKDcL
	 RCT1yOyQWVxfg/wPjubVGXlKbj7PxJPixmhkLwe7CE2wd6uHF+bqY/MFx3gDmrga03B8V
	 lQsiNew/W1qmM5IOyUHXbsZ3+Uc2T1NLmKA/JH7Pt1CUD8Kw+nruAxBz2YBKlm6FVfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484317;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=fngNPZIZZPScAr065cJFvjDrKDS7IgBYPc5aDxvpCzI=;
	b=TPTUnB6kQLUKj36el1+eBsLoNnxuTxjdm7Ms3cEcmGsn7JbW7RoLUKfhUM14Qj6ctny1
	 7bsIcVma8PxFSqYI4P4qbZ2tVKYZhmVj3+I5+VeFgaqGvhJWD6QQjAtHBj+QhqQOorFPU
	 3GOZquB4VHDRTqcyQ+/E/h3HtdUp6IhF9zi+udO41a4N+QdqlqWiIJEuV5PCRUAtg48Ut
	 vsG6XuNdQXEzHNcRSx0rXBVMN9Yk5+V9R9t3rQh2q5bO09wCj9xg/ajBRI2WGE/kqv6LH
	 h/Xu9/eBnGkC5isu4or2WnFbjBUjO32KJQQewFC8wTy+vbYeifAHXiHPMrhcUuSy8UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Io9kTkGL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45800606A32F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 15:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45800606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Io9kTkGL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796484316;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fngNPZIZZPScAr065cJFvjDrKDS7IgBYPc5aDxvpCzI=;
	b=Io9kTkGLEhksYBNjlR04BfCOtkksjmsYlQEnkdWq+GfW7pHLKnTi07b2R+MHcTIAA2lufk
	ToivLHUkNwfl7HoSHXKGyd4zeQwOldjzmkewATe9O8R+T8/vXRNZwrQMSm9HSK+grWNB/C
	xswmN4DgViDawWIlsbFIYCRzF6TFTD0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-85-2-UBD3v0NNWi2aSOeBGJWA-1; Sat,
 5 Dec 2026 15:25:10 +0000
X-MC-Unique: 2-UBD3v0NNWi2aSOeBGJWA-1
X-Mimecast-MFC-AGG-ID: 2-UBD3v0NNWi2aSOeBGJWA_1796484306
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2C2701955D86;
	Sat,  5 Dec 2026 15:25:05 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 8A6B4C03;
	Sat,  5 Dec 2026 15:24:56 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:25:04 +0100 (CET)
Date: Sat, 5 Dec 2026 16:24:55 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
Message-ID: <axQsx5oQQZVvd39o@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-9-mason@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204233428.14861-9-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Oh, I'll _try_ to read this series tomorrow... Just one question
for now.

On 12/05, Chris Mason wrote:
>
> release_task() makes a thread look like its own group leader to BPF
> programs.
>
> All threads of a process have the same leader, but each task_struct has its
> own pointer to it. The leader can be freed while somebody still holds the
> thread, so release_task() has to reset the thread's pointer.
>
> The fix used here is to share one pointer in signal_struct, as Oleg
> Nesterov suggested, and to point it at init_task when the leader's last
> reference is dropped. A task now keeps its signal_struct until it's freed.
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
This looks confusing, a task alredy keeps its signal_struct until it's freed?

> +void __put_task_struct(struct task_struct *tsk)
>  {
> -	struct task_struct *task = container_of(rhp, struct task_struct, rcu);
> +	struct signal_struct *sig = tsk->signal;
> +
> +	/*
> +	 * Somebody can still hold another thread of the group, and follow the
> +	 * pointer under RCU. So reset it a grace period before the leader is
> +	 * freed. It can't be NULL, as BPF programs don't check for that.
> +	 */
> +	if (READ_ONCE(sig->group_leader) == tsk)
> +		WRITE_ONCE(sig->group_leader, &init_task);

Yes, but perhaps we can avoid this? I am not sure, but I was thinking
about _something_ like below.

If this can work then bacct_add_tsk() can just do

	scoped_guard (rcu)
		delta = now_ns - task_group_leader(tsk)->start_time;

without pid_alive() check.

Oleg.

--- x/kernel/fork.c
+++ x/kernel/fork.c
@@ -773,10 +773,15 @@ static inline void free_signal_struct(st
 	kmem_cache_free(signal_cachep, sig);
 }
 
-static inline void put_signal_struct(struct signal_struct *sig)
+static struct task_struct *put_signal_struct(struct signal_struct *sig)
 {
-	if (refcount_dec_and_test(&sig->sigcnt))
+	struct task_struct *leader = NULL;
+	if (refcount_dec_and_test(&sig->sigcnt)) {
+		leader = sig->group_leader;
 		free_signal_struct(sig);
+		free_task(leader);
+	}
+	return leader;
 }
 
 void __put_task_struct(struct task_struct *tsk)
@@ -792,9 +797,10 @@ void __put_task_struct(struct task_struc
 	security_task_free(tsk);
 	exit_creds(tsk);
 	delayacct_tsk_free(tsk);
-	put_signal_struct(tsk->signal);
 	sched_core_free(tsk);
-	free_task(tsk);
+	leader = put_signal_struct(tsk->signal);
+	if (tsk != leader);
+		free_task(tsk);
 }
 EXPORT_SYMBOL_GPL(__put_task_struct);
 

