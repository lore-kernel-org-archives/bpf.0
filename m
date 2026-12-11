Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986822;
	b=1jwAbRJxSyBMWDFv0FR5OZwkppiBVr9E2dDXFk8RGhPmRZnPfEcJWqqaHw3ST+z0AUHZ
	 j7kDsJpADUxp7r0GPvgKfFkhx2r/1mXXPNE/WF+by/ub2pY92yLIsH95JPkuEgB4/KDvt
	 ivURPU1+ZMBqd/8vtUHIHSnO8elgKEoWSJA5W1iIoQuqvS5yOpNZLkykviAr5AnbQjk9R
	 +BELjDoQq9Ut1mjwi+fvSM6tacfq/ueMFICKFiCLAsKdm5VB+wfZvS77t6WPQ9i/GCG22
	 PfWr8m1oK+wB/d5JD7I8IfPsGe8KsrsW+CTkAqAsoim4jSoYg2cthqB+smBhYMG67uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986822;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=x7kn2VyK6YSJ+BwM4GHFuQKD3iur3TQmnT3wXmXwbKg=;
	b=c1q1MmWK1etJmK+TV6OUJ1rAmbPw+uiD/orz8aoXt/shgOzQ7qCd2HZpbl2Wg9ajGK+Q
	 pTU5PgQroQoZluNy+0IRiaTpx2bG9gLIbCFf/l1ivYGTukyoBcEHK/nPcJac2/z8xoewR
	 5tSY3usH65uof5MZsNXj5Vtz+KXusT3yrSnDfSdHwM16vIyDev2gAOF6AyMGiu+e0hcJO
	 SmN4PPJsEbmjPrwEBqI1uS+bhgIQ8EZ9K+pKP/TV9Ql6gUnwUmu09TrxOy8tezwcqjhlR
	 ouCnry8OLneuLNSK1yoVt7KS2WiDPtUO95jaJ/G8zoHrN6/bHrLjhmGmbN0z7DBKJrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=q479Wgzw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nxMUbCGb;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAB2606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 11:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AAB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=q479Wgzw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nxMUbCGb
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 23F291400247
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 06:00:20 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 06:00:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796986806;
	 x=1797073206; bh=x7kn2VyK6YSJ+BwM4GHFuQKD3iur3TQmnT3wXmXwbKg=; b=
	q479WgzwdWMxHYT5S3bK5ZB3OLr84XJ57q5iGKRncQwkC7D8j0mBjsdKHEaYL4RD
	bUKFh/mGaWbL3q+ulh/JB2ZXYukG9INWxd8iwYju9PyFh8c5qcjZHvZ2pfTrz4UH
	ppUlewFz0GS8iAoWrGZb+EViirlA4ezUlfG+9MMKUODRAx4THmk7oazK3pV1IcKH
	7219DeP10p05MJjB7H6OaTCN2mMVO9CrrtJOAdf1G+w1dEt5gNYdpTnquqZuQvII
	GEvdC491wAOHY07qDS6vvNTHE0aNtKZdaP8UmxcY5sIG5LycYR8kF3/iR1GEXcPE
	m9bBQxo2fyo907+8OfVdTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796986806; x=
	1797073206; bh=x7kn2VyK6YSJ+BwM4GHFuQKD3iur3TQmnT3wXmXwbKg=; b=n
	xMUbCGbgR5Z6coE9+ogXhpbz625LfY2AMbKk18rbz8MOARUrORm1tyRjGVDyNxq/
	Y6rvOa98uwIinGhFPORLKzn+U37TG++qKxOPGsaG4E94sInP85GIAut1vC5F+ZBP
	k1vYfnvDelgNCgmqyuTVLc9f0BjqDpKv87r2Gk22QGTaN9/4EL/11faZSHeUcPzV
	0W+zc0DDJGbn74U7Bsvfr9PWjpX65ccVr2i0HSSFOf6MlWNb+ylgKXcOmz41Q2kO
	HV7HM70JvpLuVznrhhQme+ASVYR4DK4DFCQYdVKLhwXgO5aoWNuq3zmQp+oXPqz3
	/tCWF20iopXqs1FDo1rug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796986806; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:iZlwDxO5I5J7DCyH+m0ulcNDc+3HbtBUUY6OdtIftcEXm0F
	VdJkZyyvy1dGlGr+4ArtPLyb1NJPF2yT6ufCqPPfAZIv6oWihYEr6cNSZ21CkYFx
	mLEpl1IODDEY/JOGEbfMTSYRsJ2JCnaglST311/Dhyh+TJdkBa2cDOdtpYS6dguD
	OcncCT3F32D+9/eqt+w8VqkKtDhMTeDH4zLx1Cz+rVxSV5v2mx9diNPTpwD50ilL
	cMZmWC5gdMuqNePUvyxzYqrRPz2sCDhFjCpozg/cypKYn7gG7b53YJCl1vJjTRt/
	nyXl1kJqUcnMq6VxK7dQYapIoo5ekIRUr+8SuCQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:HgnNjHIgnn7w2hLBjaOzGapP3A3bqcUz3hBFNUviBGQ=:dLqbeHy476D87dRcXUxcY2u87+BGoCto+UGMQgxJ79k=;
X-ME-Sender: <xms:q9cbaxFOt3MN9QW0ZbPSeo139ZMzeun6gDMWZrCb8HLoAyPED_qkJQ>
    <xme:q9cbaxJXaobwqvQrrgYjHdKsEHKLxqnG4CHwWc5o4AJSgewOdtrvnb_ngxOykkA5U
    NrrovAIw5VXTZYVoPd7EArUs_YVJty5cipXh9J4nCEee2Tba7HL07te>
X-ME-Proxy-Cause: dmFkZTFFBKqqCh46POjBpUBDvAtGAUTokep40M2+knabB68jqFw0Eg2rK/nSlPPzT+Mi7a
    xul3FfL6OxvTIb2QjclTRLtFo44ftwL5Mdb1Sr4v7uIupyc6/XaUHLsGny/GOV/oX23NkT
    JRm/Do+YnnqkiwsImY9A2l0tVKSrI+utTflhi73e+FaHNEybKo9zKJqG1NcFsezORS1aHT
    GHtSWUPpbT1xmzC4+XkuYkCGP8p2QeMQj6UOiPK/iIAnAdQBEkmu20ssOmCES+coWbBBc7
    R1Uw10DUVrFe8aAIRp7lTcaEEUHRdnvWFhugpfQjmXEcpyDkBkL/agjIL9Z5QSdLkHwBSi
    5HkwkfV1L36rphbsIfdhOkRMIHkIz0ZhRb3p6zxtoGvM8hGFb71Z0cSdXkBeRvSp64wkXJ
    WeJC3z9P1DZ/IZrYFkx4XzFw6fuQQyNxlbZdpZMzU7iru2DQjfJQPYR2EGNQUP+8qDJDe7
    3yAWmOF8MnmvSD1EASSrhsXFZpuo+Oqez0dM7MwwMs+wBeo4Mpgy0EKTZe5EaecNI/lCCQ
    zrZ0+hWpI4A3K4GLAX2jdvJ93Warwk0daoLZxAEAuiVw5smwishaqBqZzP2hbaiDKMWN4t
    3objEfdQSWpKEHBScaX9ZbCHkfiyaPohwINCXJPn38vNFQ57kfVYWQ8geTEA
X-ME-Proxy: <xmx:sNcbaxnD8uXWBOf3GjgHqruT9BqCTwUBdz4nERdRaST67qCt5qPrmA>
    <xmx:sNcba_-J1V-FVAAlCIwV4Ui58moL7xPiO6LTC0x31MIqN6G8P3W6ow>
    <xmx:sNcba1FtOyXawVK5NMreOd4Qcf4UDKKRPKdmjLuM3BrWWrrStUHQUg>
    <xmx:sNcba2LQUlJBp3HQB0m-Opyn5mpR5WoPCvF_JUGk16h9LlLA-IsWcA>
    <xmx:ttcba8a5vLf6CeueoyTpQFrOIKPjYmrblZZ2UweCfjoyUMlEryopXTB6>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2481332A00A0; Fri, 11 Dec 2026 05:59:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A3GrfuC-YVK7
Date: Fri, 11 Dec 2026 11:59:23 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>,
 "David Laight" <david.laight.linux@gmail.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>, "Christophe Leroy" <chleroy@kernel.org>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: 
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com>
 <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when current->mm is
 NULL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
>
> If we could make "runnable without an mm" compile-time enforceable,
> then I could get behind the static analysis argument. might_sleep() is
> a useful preexisting analogue. If might_sleep() could be made
> compile-time-enforceable, then we could make the current->mm check
> compile-time-enforceable too.

I think I'd also prefer a compile time option here, but perhaps
one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
turned off in distros and mostly used for debugging, while
CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
and by kernel/configs/hardening.config, though the default is off.

I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
itself, as both the current->mm check and the object size check
deal with runtime detection of usercopy bugs that can lead
to data corruption.

> +static __always_inline bool uaccess_should_fail(void)
> +{
> +	return uaccess_without_mm() || should_fail_usercopy();
> +}
 
I'm not a huge fan of mixing these two concepts here and think
keeping that in the caller is more readable:

@@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 
 	might_fault();
 	instrument_copy_from_user_before(to, from, n);
-	if (should_fail_usercopy())
+	if (uaccess_without_mm() || should_fail_usercopy())
 		return n;
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);


     Arnd
