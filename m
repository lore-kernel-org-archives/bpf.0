Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261401;
	b=Cvfh2UbXsJaYF4fOWpr6igvA+DaLc77URnJRxl+dX76t43eBw6cCgxMzrq9HJv+167OM
	 KQhnG8mmMe/vYV4HGOCCansgoeKkf4vTamQjiLL+L/UEbpjjpDerrE4wqQHD8OT36Mdha
	 eV4w2HrNHZG/q9/dEVUzCy7clZV2Y2vIo4LIsnUeLhfREcpGQROhgNkL4Xero/9XBBTCq
	 hP9eTWqToNpIr9ZeW/cQKaJSUgmzeW1NlqAdm7BA50JOFl5mNpsiMgvHtoc2NO7aUvcRi
	 9mwhI2GqbtGqYDWlfeAeco8Zad/IUw0lwsZzMm00fG7sGbL6DqPDAQJ4ZzDJGM48V0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
	b=DkvGX3c7oZDb75ITuv9WB8SZQ3WhpkTMIw+W7QrHdjyzhDJVZKK4vbHX4TF6xxLX0mHl
	 utXr/I4FQLmmLeYjfOvaqeIVCTWYGWrTKGVPsNbEfh6YIUDxl+cxKumu37y6LtgW3e/hs
	 Y/8DkO40/YEgJFmbsmBpKcBXrrJ3j7xR5JWz9j/0jGtzZW5z7+bNdwH0V4QfWp20dyorK
	 IIdLSfQHbXNWd7XqSdigWcv3y+RgwmpcOvzZhladBsOYZ4tuwl6nCdbbdZYyxe3qm6+kt
	 52PzgMY8rwYid1uyRQvsdHlYQhd4gkFLzvhIIZcWC781HZ53GxBoVOfb6I6PYDrXnZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GRKUf5hM;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0EB606A32D
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GRKUf5hM
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db0791748so15691055d50.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796261400; x=1796866200; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
        b=GRKUf5hML9eCa3dflii71f4o2/r6O/v+e+I7UIqoAj2M9/960QDqNq9qldtX18qVTL
         H6iGgtLknL3UsUXNDjWNjaxNfUTQKQJGszz+hFHvaVREWDIeeZCEUZZspYIoU6KOAcJR
         +uQgJf8Dtts3GW6QnkfnngeEbnaZKGD4/OX8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261400; x=1796866200;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
        b=XXljQGSoaXOGekWCMLGgSTjzm8HEc2ffsb+shrci2HYRTc4XdlGAehQqil3z5QJhM0
         BqE+C7nfpIMYXTh11+yrk91RrXH9INVIX97GZbe2qdUvvMFpcPBlHdIJ/TvNWojWejPJ
         SpBJjaBUosxv8v6xz3CIceNgA5GeTgQmroHCmu69q1eh4UEe4mDy0ABVcLbt4E/Pkf/z
         f0f2pFhOjlTy/cSCSMVncIYxE1mAJD0/3F0k/j6fQa/Z2/K6i0u9Ka3Af/fZwMHfLT4h
         yRP0gZGDnOxE+MKpPLSagODv+gpYpujOfq8wkp0jHSrQ4BHjd2taJJy2vqFMJMqZWs07
         whBw==
X-Forwarded-Encrypted: i=1; AL+hErFdj07Bo3+bseg+evkpYQOW7w2iPEE/EP7W39RYc/+blxp37nzOXFvxGx75G2/CVZktcyE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PpKRcURVaRbr4iId1mQ+kHNbQallFStR+IpDEF37vbJwMLIqt
	jNJ8iho2ZZg4CN28GL4qZrW05mZmhldaVXX37v77bH+7BQGsQbkx+xAPsoMs2dGuH4I=
X-Gm-Gg: AZFdTZe5iulr979ws63gmL4ychMwKrNGrx1p+NTo2cGssRsK0bqMbDfc18zMkafIT1z
	bHMXjxMplPWGtUdAPrWVMipV81bfcq7/rLUp01aIwo4sSxZr+UXm2WFwKhixMGE59N+PKCD3vTC
	azvW+0gu2wJ1GS2fWyv37W1wPqFftsXReFra1cHRgCG3Z8B9bxXA0BZWj4fArLxivRoGYZHnjHZ
	zf1DEjGNGIhJcw0DfUvy/1fxNhwNoJmnEF1bZWzR5DnvLcbktGqR8ULecWhamWYy0hq0AnbPQdl
	CKjxMAM1qhV4CVvBnQA9OfcXL0z42EyxrFt71beOG0XNI9JRD021HAEal1Pazlc1SFUxonnH48B
	b8kWEwKXspoIghQBvJAx38k+caX+V5BAzVEYbbaNXPFf1DbH4V7aayPkxl7rX6G2AjiuMYXduwf
	9D3n2vWcnuej1LdrQ/MhgV96XrSd10Pa5ukc0mVTIqYms7p816gWwWtOK3eEQ6CStYsxlLQeF//
	WoZpnWORElTsKBmETMkQ+Onl7Th+njc6Dr8Bj04m0yG/Jw6+3nuLi8Y0b3vuFp7KPvsytRWINw4
	NcW88k+jhFepLJFNH5t91muYeVADVjg/u2cpd9fjMXKSEgxJfKtu6VpP5l+PAHdopU2aAWlIaJK
	h8ZUutMrcnNyyksApLSMaNvoh8UqWu4UjJC19k1PVzNTpgK5deVxK3pdUZ7HkmzZWslAUvF3gwr
	N3/iG5c1jFp88nmh2able0Z3833YnCdzqyU68fsZ3USRVwLZMFPOsnoLdgDSvspf2MfgMr+VNfp
	/6HuthH7yXayISXkpk/rg8=
X-Received: by 2002:a05:690e:400a:b0:67e:4934:63dd with SMTP id 956f58d0204a3-67e49347cb2mr14049305d50.15.1796261400091;
        Wed, 02 Dec 2026 17:30:00 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df338e8fesm18960155d50.16.2026.12.02.17.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:29:59 -0800 (PST)
Date: Wed, 02 Dec 2026 17:29:56 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Vineet Gupta <vineet.gupta@linux.dev>, dennis@kernel.org, tj@kernel.org,
	cl@gentwo.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com,
	martin.lau@linux.dev, nathan@kernel.org, ndesaulniers@google.com,
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
	declarations
In-Reply-To: <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
References: <20261117220824.609017-1-vineet.gupta@linux.dev>
	<20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
Message-ID: <axDGFLDgI4ZktCmB@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andrew,

Andrew Morton writes:
>otoh, Chris had a good look at the previous version so that and a few
>weeks of -next exposure is enough.

Just to confirm for everyone on the thread, as far as I can tell v2 is
identical to v1's first patch, so my trailers are still valid. But if I
missed something please feel free to let me know.

Thanks!

Chris
