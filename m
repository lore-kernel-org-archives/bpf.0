Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965435;
	b=WxGY1KEydashPxoIwDyuWtrBbRmv0SJSTD//t3+ayMjxoih9Cm+CSEZXJNeqC+2jTC6f
	 jdKXU3u0Iv25P1U5T2xyjXa7J4r1dpyrjUtT9W9IPbSpIhzP77wYYLpS9OjFswffVpn79
	 JcQqxeR8eWClStOB5pcSwXTZcZW7SBFZKxapP86PKWfd//YaVNZEfuUdOH0A9oSeGyoLW
	 W4JjYjDdBhC4TLmNc/X4YCRHntDMQSmk5FJzY07SSc5v57Cg0KCQnOEOUH+CikU1hp/tP
	 KpHM+V+/FSKwC25cRKQ1zrvAC0XEpKAHfs6UyXW9q3sLQHsrJjDO0U6m79eOAGLxugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
	b=Uunlt1E/BGDTmIiM+wrKryMpgqezkZAGp+/3TEt11WOX/MYjBBXroq4egQAIUuK35HbD
	 DozSRa4ys8yDybR9r4FWBD2DTfT0UjDmQqpw70gROYK0p0S3j7AlhL2doITFYINKy3v87
	 VDnNQYPppn4lTCUUQ3zJS7eZshYCLBmREnoEnzQb3DJ2opt9yLSJrCjAo5Vf9qLRlUK4h
	 ihzkSppXfRLb9V8ap+Lv263BbsdXXtvug0TNHOfdIHjXdva8m6IvlVrIdOwaHa4mvcDMg
	 GFS6WESudLn0LYX2cQOUb2xxqApZpfKmkYIqMEqzVCLRLG0SBCUneRUXuuROsG8TlRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864D0606A32D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99bf7b97f12so209074241.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965434; x=1797570234; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=kRJr3eZjlZYm1NJ1C/k+1tZbnPkO0llsxVuHV70kIPgKjZkWxrB3q8ll3CRw9IQfie
         ZGBzGJxgpi+A2VooVYedglhzcpLVUK6/hDoHDghgXWFvCdKJ9fjVOW7h5099nXwaOxC1
         GAQPq28v1tQIrq9p6ubo/q+I804M2OAvzGMHAR4eiN7q62Qf4+i+1YfY9NCOCHXh38Fl
         rLCyDVKAvSqYCZCnBdM4av09LVf2RiL16YPhjgGKMlZG2kivuQ9SIRjo8MG4jILUD+qg
         lcDssVoib07KvxRrsR7dd5CKBkQEAtCqLpiDiz2zPM1RHHWItCcHx3hh7SlGwNSsrBdn
         XGhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965434; x=1797570234;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=Flj8QrAGLYH9GI4xFAUAyXZ75IxXnXXVN8CvoxOvsaz783UkI/DbZGk2pWT6xvI7bC
         PLcL93VlrM/1lRVALpnITncOj9+uqY/pe7sjh7+Qsf4H43Evr4MN1WCzSpM6ZyYZ5PTD
         xWCFc+EwdAjfKVBDqHc3OjgmWoM6lzEfJa87vU8RQ1YSoIKaESGWG+NoLkMuu1txGR1T
         IbGTdDhZKsbkAzRIi8uVll0x9QpHDCNQLGDI2GGnG35Dfn2KbbV66gv4QbNmo+7TzL+r
         d96c93ZYYoTRfj5clPJWbnxx6SFN4D0xaUY7W7dJoEd5aNEGoP1mTqpLj0Xk+dyvLqV8
         3bRw==
X-Forwarded-Encrypted: i=1; AL+hErHxcJzgTwdmMOXPHMWFuDRQmJJ3It5lOrh+r/B+3xSct5p7tHJzn6X1nhuhgbs78X03IBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSZcLML6QG33FpXtD+2K7FOU6cic1SyOXovPdF4JKO0NzKl0KK
	+GjDJi2gVhv9YuNQD4PoNBdTL9xdryEDbDrY6h3O8PdEmAnv+Ditf5YX
X-Gm-Gg: AZFdTZe26n2qVjv+Bc9WQHRUz2giCRf2WVvJ+l7AEM2lzQi6UPymbykeZfbrznEaIGn
	qbQds0w0XMZN32AT/IQy8kquYJlNCOGtcOxrXEm0mIpXftCmlyh/2vUbZXoA52hd7+10RIdHCgY
	u8yWlGo5F1lpiH6ingpP2zqKl6vAqq9soTWELGpzuQ6kQsiVMhdbTejCT+0gMD0ZlHti6qZch9K
	Gd9Ty0jAXVVQlFxR9uIVHO9BVLzWhvYN5A4de5Yr/oJ/agDDwaQl3uFZ4+P/3PxfwShVTaRlDgk
	lfT4jUhluQSg1/PcIvkjiY2Plphw8EJaMXR2Lzail0176N+wpV4Q4pDOx8n+H7ob8XjUlNdZo7V
	szEad7Nut2ELU8eNlmCLlpeUOh3K6sx/dXxnVA7csA7dQlpVNATVGUCFdZGq4VxpS5lDuHM570/
	j6jYm3X2gc4P4f1t8ye18GKKTVsZVLvAndQGvwYxCspVCg0oSUH5j1K0OQHCNrIHNcAa5XJCzuo
	fBcgLsL62bU4Urj4bs9wXsKsschXLBuyKmoiioUxD5zPI14DecAGyS0MKUWlMY2XcYF25nK0myI
	bCDCiH/3IhnVsDSYIOOyg6ykwmpfRX/3lC8jCMx/8N7qgEcFwhSmfvARFZFgLIIawH08ihobox5
	i+HZsBYEMfnQycHn+Rn65z/nt5BAAcSWoEw==
X-Received: by 2002:a05:6123:4203:20b0:5f0:34b0:a7b7 with SMTP id 71dfb90a1353d-5f069e7fd5cmr276225e0c.1.1796965434245;
        Thu, 10 Dec 2026 21:03:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f06aa638bcsm231323e0c.12.2026.12.10.21.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:03:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 21:03:52 -0800
Message-Id: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stefan Hajnoczi" <stefanha@redhat.com>, "Stjepan Poljak"
 <stjepan.poljak@gmail.com>
Cc: "Stefano Garzarella" <sgarzare@redhat.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Bobby Eshleman" <bobbyeshleman@meta.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, "Joel Fernandes"
 <joelagnelf@nvidia.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>,
 <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <kvm@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the
 guest
In-Reply-To: <20261210213738.GC401640@shajnocz.csb>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 01:37 PM Stefan Hajnoczi <stefanha@redhat.com> wrote:
>> Why not an agent, then? It needs no kernel change, but needs a working
>> guest userspace, starts only after init, can be killed, and copies
>> every event out. Nor is the guest's userspace always the host's to
>> change, as Joel Fernandes noted for Android guests [6]. Here the guest
>> kernel cooperates once, by building the loader in.
>
> Someone who can use this feature has a great deal of knowledge and
> control over the guest. I think this should be done in guest userspace.

Agree. We're not going to expose kern_sys_bpf() to the host.

No need for map_get_pages either.
Andrea is working on sharing arena pages between host and guest:
https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
With that the prog can write events into pages that the VMM maps.
The agent only loads the prog. It doesn't have to copy events.
