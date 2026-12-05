Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484606;
	b=WSWYGZWBTs2Ixug2kw4Lcw14xqxjY+f+qFBLAkG5gHYwNjvBfXRp3jFiV1jTYLFmKgVN
	 Wa4+w8+uz0Q7HZqn6mBSzj8cvX1PO0TBgwHHMzvIW50Y0J1lIheTO9MiHCyAsbCsKrogB
	 vsh1PjFtQTgwVm7vkNHuw+MvhUhzh7gR5GGbgwKu++2Wpqtv6+C4E6urD1pee0TeTCJ+/
	 pQO2mAgJsZ17XIdscCE+cT+rKKbN6my6UqgzDBLVaw2coiV4FXCXXdgKbZN3yg96dQpq7
	 lqBkj0fMg8VHKlZOB4Cf9+i/+d7POgEuEUM0AzkeuWKeY4h9CMRP/FbNykX0iTjvw9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484606;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=C+ByLzvzXnNP9s6O2UlRogMdnPfEu3xdBnzNyS5BVA4=;
	b=KJqPN9X1bOFtktOwvu1LLkgz4gttkMdanmuGnZ1V+C5sP4BNPQRaT+27ZS/gVYaOhJMb
	 Adb73RfNKcbuTDBLO6TtXD6eqIcCe7e7FhhgPXUsrNs2yBvAZQ4hS7Kp5ut8oJT1nXTN5
	 K3lNIA69cRVVgsOfS9a0D5xu9DcjiJywHF+SbdcGJ+mrdVND1OIpgXgQWCWw6Mgl9vCJy
	 Fa9ocoNIbDtXT1J8lL6Dg7DY568Q/Xc6ScJ64lRBFgU7FgbWL43BMMmHf3qtIzjnS0qu3
	 eq87BdWe1lkIZtXXCQkSM5xvuuWiwNFkzsiaR8UUz5pgyRu3SFo6oV6+i1VNo3nhj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aFwcY9FH;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BEF606A33F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 15:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BEF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aFwcY9FH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796484604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C+ByLzvzXnNP9s6O2UlRogMdnPfEu3xdBnzNyS5BVA4=;
	b=aFwcY9FHQc4SUe0OHxvaGqYAKw9/vTiKQeHKI/zo2FxDbkZvEfPAAvQd2nKyDP4XjUFtuV
	or7iZGL28DJ4FGcUBWTaY+fr5frfqp3dG5nx+1zNoMZejrYG1PfODQaE614+dwqbYf/WRq
	yVGUQP1bDIU8N/DBOLM/baEVB4kLa1g=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-55-RO1Nfjo4NhKnxz8bjBhCSQ-1; Sat,
 5 Dec 2026 15:29:59 +0000
X-MC-Unique: RO1Nfjo4NhKnxz8bjBhCSQ-1
X-Mimecast-MFC-AGG-ID: RO1Nfjo4NhKnxz8bjBhCSQ_1796484596
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 355C118002C3;
	Sat,  5 Dec 2026 15:29:55 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B3BE7180A85E;
	Sat,  5 Dec 2026 15:29:47 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 16:29:54 +0100 (CET)
Date: Sat, 5 Dec 2026 16:29:46 +0100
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
Subject: Re: [RFC PATCH v2 7/8] signal: add task_group_leader()
Message-ID: <axQt6sQ3uaT6nDsm@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <20261204233428.14861-8-mason@kernel.org>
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
In-Reply-To: <20261204233428.14861-8-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/05, Chris Mason wrote:
>
> +static inline struct task_struct *task_group_leader(const struct task_struct *p)
> +{
> +	RCU_LOCKDEP_WARN(p->signal != current->signal &&
> +			 !rcu_read_lock_any_held() &&
> +			 !lockdep_tasklist_lock_is_held(),
> +			 "another process's leader needs RCU or tasklist_lock");
> +
> +	return READ_ONCE(p->group_leader);

perhaps rcu_dereference_raw() makes more sense...

>  static inline struct task_struct *next_thread(struct task_struct *p)
>  {
> -	return __next_thread(p) ?: p->group_leader;
> +	return __next_thread(p) ?: task_group_leader(p);

Well. next_thread() should not use task_group_leader(). I'll send
the patch...

Oleg.

