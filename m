Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484957;
	b=DkrrBkWEhl9NXvhnuhIjoOtub16S796jbKxMZ6SojxeX5uyFGw5j9yqeZHmKq80l0R3n
	 mK2e9quJ64zAO/rJAJtMo6idZB55glqhyfyvaTndtYyj8wkjWW+3f6n39c/w8DJNSpsZ2
	 9gi9GI+1slv8WJDMeiqia64MitPH10A44JmcVqdgYAq7MwkVKKlSy6hzfWUZd7/S/ePIw
	 0msxnVw5b3cV21PRptgVU9WdEqC/LtcqjVUeDDm6apLMpj92Nk228N8Smk508VzrDiaNh
	 FMM0EteVABQIWy0+ZoaAWagTGbsigItBbs4mHqflpYqB/c0Q37aG1Kxw4n1g9bHM6TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484957;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=Mq7a9PfFm4a9SIJNhgtUfEWws9u5jDGj3q9DpS0IcRM=;
	b=c4zGC1QPt9K+b7FIxUcr9nvZKMadnNWbmZsdpPgVmzpaZaaOJ5O6yvZ4+U8HeMWDj5z+
	 sHgKdNtPb1ptJ3lvviGmD3R7VnSfUPGoXzupEfW2NwSV3rb3PZQgd+IjuIeMWXANxq3RY
	 +LPa9fhr+9C2iK49zM0xUE2N+H85R3hSlAVoWV/pWgyeH6K6KMJK+iUporHhGDTzXF9f8
	 Fjm5kDK4XkUF8xx66c6WAry20tk4HXwIYrGKS2d9U7eCu+esERKwNqDa1grQh5MGCWzRL
	 yPCJiZNfu3eDLMCrBnb49LsvLRvCkDlw1U6qfT65IV/a4K5tr7nY+tSP3bRh9IVvSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BCKfaAtq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19F5606A337
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 15:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19F5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BCKfaAtq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796484955;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mq7a9PfFm4a9SIJNhgtUfEWws9u5jDGj3q9DpS0IcRM=;
	b=BCKfaAtq1wLxcb3RSwxweL91DVwOiJokVwVpO558jWAzyl86XpzXyzdDJXNFET0YJGu4pD
	X9UHOCunp1vhN3+TJ9G1RJ2EDxQb4PbS5Y3mDYFI381liAw59PaAkr06THNdQi5z7gNTM3
	JIlX0zejCST5JsAIRc9KJVaDlOjYmBA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-551-uHHmGOFmNYK_kfmuumqXZg-1; Sat,
 5 Dec 2026 15:35:49 +0000
X-MC-Unique: uHHmGOFmNYK_kfmuumqXZg-1
X-Mimecast-MFC-AGG-ID: uHHmGOFmNYK_kfmuumqXZg_1796484946
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AD03F19560B3;
	Sat,  5 Dec 2026 15:35:45 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B1CC9180054C;
	Sat,  5 Dec 2026 15:35:37 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:35:45 +0100 (CET)
Date: Sat, 5 Dec 2026 16:35:36 +0100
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
Subject: Re: [PATCH v2 2/8] exec, cgroup, prlimit: prepare for group_leader
 resets
Message-ID: <axQvSHPDwnJ2rH3z@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-3-mason@kernel.org>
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
In-Reply-To: <20261204233428.14861-3-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/05, Chris Mason wrote:
>
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -3075,12 +3075,12 @@ int cgroup_migrate(struct task_struct *leader, bool threadgroup,
>  	 * spin_lock_irq() implies RCU critical section here.
>  	 */
>  	spin_lock_irq(&css_set_lock);
> -	task = leader;
> -	do {
> -		cgroup_migrate_add_task(task, mgctx);
> -		if (!threadgroup)
> -			break;
> -	} while_each_thread(leader, task);
> +	if (threadgroup) {
> +		for_each_thread(leader, task)
> +			cgroup_migrate_add_task(task, mgctx);
> +	} else {
> +		cgroup_migrate_add_task(leader, mgctx);
> +	}
>  	spin_unlock_irq(&css_set_lock);
>  
>  	return cgroup_migrate_execute(mgctx);
> @@ -3103,12 +3103,12 @@ int cgroup_attach_task(struct cgroup *dst_cgrp, struct task_struct *leader,
>  
>  	/* look up all src csets */
>  	spin_lock_irq(&css_set_lock);
> -	task = leader;
> -	do {
> -		cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
> -		if (!threadgroup)
> -			break;
> -	} while_each_thread(leader, task);
> +	if (threadgroup) {
> +		for_each_thread(leader, task)
> +			cgroup_migrate_add_src(task_css_set(task), dst_cgrp, &mgctx);
> +	} else {
> +		cgroup_migrate_add_src(task_css_set(leader), dst_cgrp, &mgctx);
> +	}
>  	spin_unlock_irq(&css_set_lock);

This change in my TODO list, but for another reason: avoid ->group_leader
in next_thread(). I'll try to send for review. If it can work, then at
least some changes from this patch could be dropped.

Oleg.

