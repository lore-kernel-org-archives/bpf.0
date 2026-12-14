Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255411;
	b=vFhnWxDLhmgTeg1SWvECV3o8f2cPh4yZYZzmRCtZgYxAaSlU/MkmELwDkPf7Rx4T4sdj
	 +NVMRVY/fhS2Oocy+wypDvzg+zrtouWOjvNWrx8H2KZ043WnVFoJ5Z/zZWMf9svK/D5t0
	 1gMv3DuJ8Fp7zlN0PDEcL9QXXXFOWx86c2RysvXEha/s9tPtaYgfYmQaCqWRO8h1kDDv/
	 U5dInl4d9EAl11G12DvAKnF4mlyQRxR3919YCERoh8zWwM060gho9SaPMgK2sLcDBJsMa
	 IQgJS6TuOBGMF9c/RzqWZfAAsL3flFgd3hKEdcw8tZvz8nGVeyHjbCLlgVPCC/8CnYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255411;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=ErI3wDePyE4x2cXH6qaDaLGKdKNlGnGtIFZdpNhRcgk=;
	b=SPLIb9Q3WAq3On8t50ctH4QHeV4/cdFoDzAJktPlXP2X5D2We+qi6+9k7T0GWhfwaIyP
	 QIWkjz1FSyEmWZrb4z87cbul9ULIgoCBtd4I5JLnOs6UQhrNh6cmIvYC1CJRgX3eJusuk
	 eig6wV4E50Ld4AGbLL/MsyBjuvSXbSCZGe7ZvPskzC5bTbuvXW9ZE0N9vEacd+jVHJ6fB
	 vU7Os/+UB/1y4V3nxKO5sfOlqxTvHA6/ItHocm9+aIeiH2BcvLUbRSNQXgsoVSfoZkFRh
	 9g0faSd3C1cM3HC9p4jNQPCQCh00RIq/CdVnLGQXK7LQ56ubiQhWfa+ewGv9ywNoArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RblDzXso;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCA9606A32E
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 13:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCA9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RblDzXso
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797255410;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ErI3wDePyE4x2cXH6qaDaLGKdKNlGnGtIFZdpNhRcgk=;
	b=RblDzXsouOUYIt7maPf0b9Rv+d+arfQ6AvXK9iRZ2q8cI8aHDsyVlSBWeUU6q6zZz2YP6J
	hlNpChmoVozgs0cns2UeZjLt3P/ehYFDXrPSwdE9qirxxx1FCDkSPKloyZ5Cz5FXtxRUWl
	UcW4a7HKkgWEjb4u/c8ezxjctR9NWvU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-612-_am3OJtXNRWrJGOX9_iaeA-1; Mon,
 14 Dec 2026 13:36:44 +0000
X-MC-Unique: _am3OJtXNRWrJGOX9_iaeA-1
X-Mimecast-MFC-AGG-ID: _am3OJtXNRWrJGOX9_iaeA_1797255403
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D86FE18003FD;
	Mon, 14 Dec 2026 13:36:42 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id EB2C8180034F;
	Mon, 14 Dec 2026 13:36:39 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Mon, 14 Dec 2026 14:36:42 +0100 (CET)
Date: Mon, 14 Dec 2026 14:36:38 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng@xiaomi.com>
Subject: Re: [PATCH 02/13] cgroup: Use signal_struct to track which css_set a
 process belongs to
Message-ID: <ax_w5jaYeSvV_I2S@redhat.com>
References: <20261212013028.2105011-1-tj@kernel.org>
 <20261212013028.2105011-3-tj@kernel.org>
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
In-Reply-To: <20261212013028.2105011-3-tj@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 12/11, Tejun Heo wrote:
>
> +static inline void cgroup_signal_fork(struct signal_struct *sig)
> +{
> +	RCU_INIT_POINTER(sig->css_set, &init_css_set);
> +	INIT_LIST_HEAD(&sig->cset_node);
> +}

...

> @@ -6756,6 +6792,7 @@ int __init cgroup_init_early(void)
>  	cgrp_dfl_root.cgrp.self.flags |= CSS_NO_REF;
>
>  	RCU_INIT_POINTER(init_task.cgroups, &init_css_set);
> +	cgroup_signal_fork(init_task.signal);

...

> @@ -1791,6 +1792,7 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
>  #ifdef CONFIG_CGROUPS
>  	init_rwsem(&sig->cgroup_threadgroup_rwsem);
>  #endif
> +	cgroup_signal_fork(sig);

it seems that cgroup_signal_fork() can absorb init_rwsem() above,
and we can remove

	#ifdef CONFIG_CGROUPS
		.cgroup_threadgroup_rwsem       = __RWSEM_INITIALIZER(init_signals.cgroup_threadgroup_rwsem),
	#endif

from "struct signal_struct init_signals".

Oleg.

