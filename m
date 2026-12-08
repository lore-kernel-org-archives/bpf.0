Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703958;
	b=hEwJ8/9nnmAm9PvlS9pBG+GXlvsZpGh6U0RvZafkrRfFWdq//9YReRPX6w14XqUACalt
	 ktcjaDT9ilcZPVkeMNnu1TbyxCqTovIQbaYs/LYygKN13QB5XICrSTJ3Wu7B0Dgmo0qD8
	 uLVixnXXhNRg5hThnp+vHEYnCUJqiaUtyJf3URpKgIUQJhyN1Vx+WrZQgMWcZYyCEt7ar
	 6QGo1aHtwSOoZp9jHtpYeiqBVP98SB5p7LbL/PTu6n1YTQ7e790H261aQCGzaPJRo6xbJ
	 qyzAillgEa2jZ57ChFF3pkrZaaUAmPyQ2hPIEK4YVJYic2pc+F4sdjIGb41Lq+4jY4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
	b=zan2m8JiPT43MlA8tZhyzzgt+L8w2/+/A1soEYb0XYwNaHNyEPEwy0Ch/ctW8mzTWVTh
	 bLEL6tr2Yp7LOj7SHfo/RqezUAUQYEE9nzt8oj0bNrp7mxLSuuDID3VZ/A0QaQhlmP+Ik
	 nubxpXFdMfsBw9cb2Z+Vl5ZURsCcO/tT/Rf9aIzXxVKuE/4uB665MZIUvrzsfwvkSGN+U
	 Azlev/RNCRk36XIYx0lx5/jSt2I3xzg/K4cth/c3tEeu7Y++QVvLHnQbKdQKtrhQZrYeH
	 Jd9I5bLqpxZD7zca8ncnyeMd0KxbRiI5LoT7ZdlnuzqbS0gVaNuAhfoonTNJDEq3J0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LROaseUx;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE16606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 04:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE16606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LROaseUx
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso234433a91.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 20:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703957; x=1797308757; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=LROaseUxfQu9TUCYVg1d6rVRpSqHSRNlU/M3eEAH6tORsm9ie+CW1i29uUM9VwDgkx
         MH31oFGWlShfVTEsPCrYmP0Jv4mGkttd39JSnR3XPv7eBqZlTTHZUq60KEjwTlVoWwxr
         qj6rXy14GyeCVEXMCoCvFKQXOXo3sHLmnj+2qZChojsWMK1a+dbLACdyS5133GUNw46R
         ENhR1TDMH/yK6PTo4HWAAHwTFqTtYS8E7S+3eF5YDYid6qOw0sPto4vIHLuWLRHuZ56W
         cFl0CJuHOSVKO2h24fbdsYzhDxSsAGezKoWJPp9f1FwJde3RBdr689yBy7kTf+J6ndjk
         92pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703957; x=1797308757;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=cFiI9cgKd9lziDkgJAF/RKEbrfk6XK/+digFsRNPeQ+Riw2XjlZoIcOz6QqTT5GATB
         q5C6UmGlxp9P5gHZ7Txm8JN74xsaNAp/aPfZV03Tzfa/sll3R9BtqxuQxwCiLbpu1CNA
         CyCRQATaGVT1eZzsMMvoU2XTDP1N7uYMRTdbZvSvuKn4NpLTtWtV62bssLhOPAQDc2nN
         dFAlOX7UiYT2wgrA0TFA+REhOITvA46ukmlfoj9So/7rIb4H1C/1FgGnYJOYDr+r0WJ3
         cCM1fdVAZe1fbAXW8DROcGRQzhW3wClx7jwyYw7jpIVw85SsJNnL+T+JnWU7trZShwwp
         zLYw==
X-Forwarded-Encrypted: i=1; AL+hErFZmI9kljcw9iJA7Kbaxl37SsKPp+3IKSBRpDWkNJfghwE5Angm8yOb8GulSr3HFoHA6s4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDc1l6ziwniSGDll5sD/Z+PwPYtmtMo9/GYbWY0ZsJt6LWoO0z
	LhHt4KI0Uvj9euVuYU5AxYUJ1aDeckNNEkZsliRTd6t4wr45JF3g+CJc
X-Gm-Gg: AZFdTZduWl/V1WlfosOeVtG2205sklvGkGmwP302TNtaHR19oM1yld9qtn/KJAHgxAD
	7rPogWeNqbTzeM3xXQfPxoTkHaf+jzYv8r/m595LJdN2LEgtT014f7awD9B/vSJRlRVr7R9CwOu
	16ari6mtjStjZ2cFzC0B80nIO3dgof0CBzA3Z0CKqeKXQ5ZavsriApJVdOKpeqJGJr2gtG/Qz+6
	7FMU3iMcXQDeB4/a6r7Esfq6aO4P8j+8AeHAYltWFG0GPrcC1W4dRKE0nDeRuPM4aODaTvGuBo3
	ZssZOiWo4ueAIRHViAruUJW0sryKmQX+PAnsaqOFsGMy9L9kRvZsiKOKsGbyHz4UG4uH9RER0Fn
	PmhRZLOglHgLKnYPatR5cnIIEQeu/iGFfkfPUeXQL8P7sLHnVTl5GnMB8ohUfSPioBrTjBlrTF1
	K9PGA0SLl87jV+Dd/GW2cDPVvPWznHPChe1lOSNFCJSGxTWLf6ft2v2CdCog4PO9gW28DtWC00A
	ydaajtYNks9FllX7j+1vjYapVCjJkyuZi4e6f0lOp0rqgF1kAhW9xNtKMdJIForRKz/P4xnz9ja
	flAoxK3FI+jJj7ia6iXog+j0k+yP6SwF9wTBh4IaPeeFaYJjbG/Baj1KV8vYHOECLm5IDWDr5E2
	OD664PtAsjOf48u3Rd0+Zb4mK1YppoqJvpA==
X-Received: by 2002:a17:90b:548c:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b5e06baec8mr11189215a91.37.1796703957495;
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd044bbsm2095174a91.1.2026.12.07.20.25.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:25:56 +0000
Message-Id: <DNF2EAZH47YZ.COJV5I8150K5@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <linux-mm@kvack.org>, <akpm@linux-foundation.org>, <chris@chrisdown.name>,
 <acme@kernel.org>, <yonghong.song@linux.dev>, <eddyz87@gmail.com>,
 <martin.lau@linux.dev>, <nathan@kernel.org>, <nsc@kernel.org>,
 <linux-kbuild@vger.kernel.org>, <ndesaulniers@google.com>,
 <morbo@google.com>, <justinstitt@google.com>, <llvm@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <ast@kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>

On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
>
>  include/linux/compiler_types.h | 8 ++++++++
>  include/linux/percpu-defs.h    | 2 +-
>  2 files changed, 9 insertions(+), 1 deletion(-)

Nathan,

this is a prep for GCC build, so kinda in your domain.
pls ack so we can take it via bpf-next.
