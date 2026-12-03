Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261713;
	b=Ajs8aJaNKJ7G01yABrsNd2wT6t+fIrKQD0Lp1F1yefI0U+88k2vxePGRfI53Q7UvnnMj
	 U57Wc9t2WAN6BR9fLi2LjUdJgSWQul7gPdbn/zUqkGJqEJwpsti+GeeE2inql6hCrO6uz
	 q0twcydO6DIU6idOebyjeDbJFx+Vwy3CtRaDtWDCCp+EjeKd68CYX7EkYoqXVxaofIhkS
	 NonBJwgdATM3tretUFX+0ecIh0ejSXEBfE7B3LFLqjz64ymoZtJo0C/JMnUHEN+v0VfAh
	 POU+JOX9i3dTmmjKkBK4SWpHzLW7Uz/ayNGjqL/9Mq+5q/OudvgBUMqZJANmW/jXkwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
	b=XAFSp4x7HKrNoI0GEC60SJAGYzKpD1bM9V28zOrW9HEEYuKhLLAF8rPc4GYPbLRbF7BL
	 XOE/39fOFD6f+Y0GN+QD0aOXvpmAEvViB4NGXzM11AMGGUjbbOaxXVGZCYymaLRSznwkP
	 8Ykc0O5OA4umup0WwxWGvdjl1rRe8LBlp70gNSLgKS4cH+OwVHSJQBIx+J65GPS7PXKz0
	 rnjHJKAywMpKAv8vLwLq5ja3Qf2vfwWZR9DOoq44QoBl/7PwQ7DDTM8umawSYrtmt3Zt/
	 grnt+nZCEXSrqH7AEN7tAn1w8MAlqIlmjzRMYdR7pGtjrby31d3/unb09gkgu4cKkyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bka6zMop;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE640606A32D
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE640606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bka6zMop
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1896315a91.0
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261712; x=1796866512; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
        b=bka6zMopw7HMKpId8AT5L8R7/3wHiuYAhgdqvuIe7PiylvzxT0mZCNEpx1g6RhcpYU
         YQeSpbLyNd7QZzh/ie6CZ1s5tfUEBN2wJxnT7ZC9iwARA/FnIQzWaxY9iO/Fwgk9CY3T
         80cH5RLD+pjFUIBeTcRzkfepFC4MEq1hurPflqawH2m1YViptWLOaKltkCv7K/S0OQ6+
         0iHzLp4YW3FpYsfkMkw5nYvdd/6xja8+9wGFXmWYi3z2VQAf7ZYb8I0rPDOZbIbHhqYq
         1rzuR1yNFAuquPHH8P4HOdQ7m3h6wOQCKFWf725fQwjl7a3Ybym0pwJwdyPYZOCvNvmL
         D6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261712; x=1796866512;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwS2ejav5Uv+ThoW83yrA8sXEwM1wLiJSIGSbSSom34=;
        b=OTccVlna0LRv2suRdLXhNU/w2Frt0CvsLsxuda5p9VJtMClmQrvGm1HwMuLyFVhGur
         AvVdoTsWHphfTjK7De/ObCweFQOcpNTDB6jw9+k9EtXqOPudKNL/XTimAw2DK8wD6kR3
         UwZtXC2aIRZ9NA+ZQbJdW27n5lCS9kytw3aW6dLgqWgo0jilfKrDUHAju4f6C1+LNUkP
         The7uXyX9JZn79deU6XnbBrMjcaKgWyQMQJtJDPPduQkiMgeQ7TqPJk7JRcwOdCkReCp
         V50KyLNn4W6ZdwpUtX8x8jhL1WMzCGyJfK7D8SdLHgK4zxyUpO3FmKnTWJVXJRBBwk8n
         fHwg==
X-Forwarded-Encrypted: i=1; AL+hErE/gwtw8TAmKWTDBn6JPqHifvMVPj1WUqlh0YXxYOaU+findtPlRCqD0rz1EyTnPs4t51U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/gfGwaBdlXOZndJad8r3EEM5jonYmYnjOqxqVy8VmqN+EeWy6
	c1DA9bycEr2ABcOOyzwPB1vm8rYZpdst8fZdyfgeEyLBJa9U0/5xqsJv
X-Gm-Gg: AZFdTZfJMlef19hz+jcPrRSVI+/duEf9hCiN/EJm75+VWqzc+iURQfEaW0ovClxQLLM
	hYWBaZ+R3kVubOsmJW6J7jabBxMc9aLUTGteoqQo0C36pcJmRv0xaojqVqgok5TvejYxLhsgS30
	xV4UCKrB+6bMbkR3UfzwdcMk/GzkwTFRYfNcWM4HavjzuM/Y+4Z8coboF2y058u2Igcgh5/C7PF
	ydMFYG/QaOJZtxd6Q8Q2hmKiiFx0Xcy2Oi5x8Vi/rhfe+PnUUFioIjGoLrqbLIfBx0/ec8KKlsO
	BJ3E75lEB5GymaPleeESJZ70Tji6FkxY1Kq0aDWO+aky8/THds1+grnswgOhhT5JTZh609qLVaI
	sQyRrY6RmU+ZlKJdyFgWhN9pUItZe4KnZ4c6tkzJnOJ0M9FX/WDRIshG+7YZnOKKXBkMsy0rQRr
	g76pqxGriJ6QLI/l+8B7judu5cCLjFjVxBw1Iyt8lfQ8jjM3zSYXpomz3Xxqrztg72Pf2QrW9vm
	Wbs7g4bc82o6wr98bfvjSLfAxk4R0crurNA8eDGarygObYCF6jRzlKIS2aRwbucBSZ4FgtzATb+
	yDkIQj6v2CRiUeMj+vZnnqWk5LTZOUXoJVqD1y+ZM3MFC6lZLJBu0sQ7EN+HikPR6E/jzZRTdh5
	vDXzkpJ3M3ZmNxN4FD9QijKBhLKdNeFqosFRQKipwnLKtiEygGq7RCQub
X-Received: by 2002:a17:90b:3a45:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b41cb0ca88mr38728415a91.53.1796261711940;
        Wed, 02 Dec 2026 17:35:11 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78769b4sm1638345a91.10.2026.12.02.17.35.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:35:11 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:35:10 +0000
Message-Id: <DNAPMU4HJ0JT.2GRZYJ1G9KU29@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <chris@chrisdown.name>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <acme@kernel.org>, <yonghong.song@linux.dev>,
 <eddyz87@gmail.com>, <martin.lau@linux.dev>, <nathan@kernel.org>,
 <ndesaulniers@google.com>, <morbo@google.com>, <justinstitt@google.com>,
 <llvm@lists.linux.dev>
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
References: <20261117220824.609017-1-vineet.gupta@linux.dev> <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org> <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com> <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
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

On Wed, Dec 02, 2026 at 12:04 PM Vineet Gupta <vineet.gupta@linux.dev> wrote:
>> It's really GCC behavior. clang does fine as-is.
>
> Because clang ignores the construct GCC warns about.

For the variable, yes.
But clang keeps the tag in the type of &var.
this_cpu_ptr(&var) gives PTR -> TYPE_TAG 'percpu' -> T.
So this commit will remove 140 such valid tags?
Doesn't seem fair to clang.
I'm probably missing something.
if not should we push/pop -Wno-attributes around that one construct?
