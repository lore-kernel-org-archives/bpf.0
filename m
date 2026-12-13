Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190768;
	b=uaLjT1ohvS5LU33MDcRqYVIYO01oBlr3+jhZhIu1oZcOz5iKHN5/0DrzvnK/vUqvQGd0
	 ZUBK3h7mVG2bt28J5TXqGKrj9Vrk1iJ4DwgpFA+XMp2ikf2XPJJd7tOACus0ue47USzSR
	 IYiXxMeYEx5fA+Qy41Dmxtyb/f40BQCBYw5WlqH2orhGrkTO2aic6mV55U0t7brm2hQHk
	 +dnksq1h6Ue0WMbm0lEqFlOCRyQ5K8fOkbaDG3usq8xtVSV5oLBU7TAwBKsj3yjwW2OG9
	 H+dzNI4ksCJcsMN6QV3LiH+B8TDEFsxiyEKc8fvaUViVs4xOLE/G1G4T+3Lblg+PUuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190768;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=5CNVqJaNFgqyZKoENF6vsSMT0l8PKOuvffTWwzdVD8k=;
	b=4LwzTKXEt9FwvlxmSfWj3DYGp1SpDzaQ+jspOwEJ3Zb5jZVDt/c8BJOj4NWUVxbdCCgq
	 5Kb8aILm2cHt3jmNw6mIENgeKEJdNIiEaITe5ZfHCC65sZnYgSPFLUjmaQQAlpcsn11Rp
	 dTZlpkTAZ1XcDb3P3UC1hQJ89XuIjO6rQKQXqD2IGtLShVX4v3PGKID9syPOgj+HnjcKX
	 YvSpBAqW+BEFzuXznEQJ0Ygaz9q+t0zktc231y5htH4g8ksamZQIiz2bfEHKkhBd4HudT
	 yetKu+kXINUI8OuSoYFYJAadKZMNNRwwpjNZLzZ48FnIwvlsWa//d6g1ZIGYEKCb62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CCIKRRtb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2727606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 19:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2727606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CCIKRRtb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797190766;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5CNVqJaNFgqyZKoENF6vsSMT0l8PKOuvffTWwzdVD8k=;
	b=CCIKRRtbgJSVr9RQ+TBZV+WIqltJWHbVDh4g6P8ZMlOfbRdqUaMQceX81x7e+g8HY5unvO
	S9R3XHWSHnvFCrITGEugfQmbOcSSFeFmWRFJYZc5+xtPNjaKWv67U709n3mXek66gz/2Mn
	m2uniTAjjtlL6jkWSlWa802ri7TCu/w=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-650-OECL14ESMBuvIB9v2vCxGw-1; Sun,
 13 Dec 2026 19:39:22 +0000
X-MC-Unique: OECL14ESMBuvIB9v2vCxGw-1
X-Mimecast-MFC-AGG-ID: OECL14ESMBuvIB9v2vCxGw_1797190760
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 507671800473;
	Sun, 13 Dec 2026 19:39:18 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B89B7421;
	Sun, 13 Dec 2026 19:39:10 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun, 13 Dec 2026 20:39:18 +0100 (CET)
Date: Sun, 13 Dec 2026 20:39:09 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: ZHANG Zhengyi <zhang.zhengyi.b1@s.mail.nagoya-u.ac.jp>,
	David Laight <david.laight.linux@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"x86@kernel.org" <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH 0/2] uprobes/x86: Emulate ENDBR as NOP
Message-ID: <ax70Xfpy41pA5Iom@redhat.com>
References: <20261213-uprobe-endbr-v1-0-fc7927b91c41@s.mail.nagoya-u.ac.jp>
 <20261213102315.73cf36b3@pumpkin>
 <OS7P286MB7762220945023E9A2207F47D98512@OS7P286MB7762.JPNP286.PROD.OUTLOOK.COM>
 <undine-1797178572571097212-cb9a69d0d3916ce4@undined.local>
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
In-Reply-To: <undine-1797178572571097212-cb9a69d0d3916ce4@undined.local>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/14, Masami Hiramatsu (Google) wrote:
>
> We can just reject probing on ENDBR, and improve userspace tools to point
> it to the next instruction. That is another way. Note that the reason why
> I made kprobes to move the probe address automatically, is that the kernel
> already knows the function boundary. In uprobes, we don't know actual
> function boundary in the kernel, this means we are not sure where is the
> actual next instruction. So it seems better here to make the user-space
> analysis tools smarter.

IMO, this seems like the only sane option.

Oleg.

