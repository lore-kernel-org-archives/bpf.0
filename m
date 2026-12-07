Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675714;
	b=WJhG0CbkWzFKbnUHNmbCbnngOQGuotIVvfTDuXeKm0iY6xUDB2I+nUzPW+zRQueO4iAY
	 KzY1btjdtD3yuHYrE7QxfXqQ7JSSJXl46vGa/FFxVT9gLVgHGVpjWA0tgfAOlRY4SNTH4
	 /Ql+xgtUfYDOlUrP/kXkgZIDkLwKN6+1kfatX4zGpjTUHQYOxmvmEqIdCLW1WJ1AT7V4F
	 iJuPVqB7x1vwhS6OFC/iuKioPo8T6wwrsbdwP1mXJwkrXRyt955GQAs7mwc7jU6CMQdB1
	 D4jJeLR+eAAaOPS6DKjPxNTTre3hQv6btVyjkYCZ9iRuq2YqYHbV1G66EkdDukYILAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
	b=Apo9WLKohIm1icah/j6aML2+h0bPHhlPSSOI2TQDHyFJorySIU1eXg+Px5IvF4W1+ffZ
	 4TZZXyZpqIQ/a/6ZchmAZntEWWdWf71uDf7zumRTMVbKOV4WMOMVmesas6jd9W+UBz5kB
	 kk1otVxCFA9DRaS2FPuzg6xKptzxRrpJBjG9AzheT9wq7MF5bH9TPm2XxdZmefVutRY2P
	 zwH6/2ROSUzCnALJvc0wkow5G/WttrKQBzI+ryyyiQ9ZaqWNOoRoCdlt26Wf2nck4aqbF
	 7sgE35MGm8g35Zoq3dYawD2iwCwXJqH/9xk9N2jAGBnFz/UXJF/shdZ4QNhd788eVQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM4ZpoBV;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241FE606A693
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241FE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM4ZpoBV
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so2580125e9.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675712; x=1797280512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
        b=wM4ZpoBVpNxK363GT2rsp1vMoIQTmqecfMfnaGcFgCLgifJJOP9RDc7zFjnIUHMi3q
         BYImDIcAnt2znLeMgQPbU3bwZLJhNxeot+g+kDet+W0+SRefT1BuDOsoFQmoEK6RES6w
         EWmHHnUaw5A8oT2TVwbIYsqvCUC7VAtexYmmQUOA6KaTPvZLnK8+r1HwA/OqbxDaN8FV
         iAitjR7svrJznCLjOorIbkHix1uAcEjCz6UepHQ8Z3vK9yN6dQ5EO+Gya5rRIORlfAs7
         k0xMBnUqZz/SEZCuNT1DE8elcku7bXzQwbGPLzaNSCnMbZr9I+dEjg7YkHR2YenRabzI
         nXwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675712; x=1797280512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRj9M0iWftM5uXabSUni2wrOwflwZweV+BHuFzyrYao=;
        b=nBfe6jP7jRMHZRYbElFYAiICEmc9GQZdfbEGLPeCqSebcgQdYVzISk6KtmRNUfOdgn
         BxY91+4taaDg6h97JO2YbzsX2CqUwRe9ULmImvtceRC0jjiy3WE2OrZUr2pI8dVyzgfo
         1JwWP2tsh0SWOM8GpgERcK9+16QOFw/t3Vt/0sw3k+WSy9JgQ0rj/hcOcDEZpdmMJrbZ
         55pAXhJRj90zjVgjdkcsHKKFvjOkiXJirBEBXaeWBKg1rpzgNnctL0ASad+2mRAMDJEw
         R8tYZA3JCBMQex6HFEEhFIu6/GFAYu8YqlEz6zgShD9Ofb/Wtpuuz68eAqNLOa52ETUr
         +5Eg==
X-Forwarded-Encrypted: i=1; AL+hErHHqSY1AKO08JLNCqL1Dx6lSVGdSm6Jx3KZRhApJ3ZdB7JhBjs2m0D6eSq3NlCmS4Mg41o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yL1mRmnjKGtkkFVB+KI9r3Zw+VPS8s2PqXArWeI0ksT7jDWxn
	4knBYW3xbzl4wsFOAlcetPKZ1oIp2gR3Jg8fbguJL9SBstvDEa+UDDcp
X-Gm-Gg: AZFdTZc7mSUakaerCEVU4WepQzwcnj9WmmfY5gRAyhxCAxNSNdQzggMXajH5WHy+vFP
	nkX61lfSFwomizdGBgpBWWAseg6mGCgnrZ+0LkWtC9VEO/FLeDw0zLyiqAmdufP60EaeXBCPaOJ
	6oFduQBvl2zTprSGiO3mqJnt2J/0PcH/pfev6UOTY15WJq+HnsTrCqeBEwFTqD/a4ZsZtSRsgNH
	ED6yDotvlsGlEJ8sNTkqhx2MKL4tOzWLzHxX+YmGu83crrw77gaApv3rV4lf1hzsssvqs02bfmF
	J+g/jV9HMa1pr8H1+LcYDiYWyDCEgXQcrQS8uybvrZn9Ffy05VS0XSvKbqwt7r+0oU0XF9Qr7sE
	3OXhJ6LMUp249hVz3ar2/5BtGos8JDypnfQK9xy9pmPsYHrfz5MXruyjhJyfoTJvWMlHgvF3hBq
	+Et+6LWi99jmGEufj+DMYFAxPQOG58GS83jg5qFcuNRcywP8uUjHG5x2YQqr37ulVY8UBEuztH1
	JnJUHJ8Sm2i1xy7gO5xn9wJ4gw1PAjZmAYkPSc4wFUJDTHNu0HSo3B6e9xuhfhk9lOxbhFtknVs
	fIIzPVh/y+SM5K/S6PPajgQZi3cehVnkBCLLInPhuJqvEqA=
X-Received: by 2002:a05:600c:524d:b0:4bc:541:3765 with SMTP id 5b1f17b1804b1-4bc06bd562amr14866035e9.14.1796675712509;
        Mon, 07 Dec 2026 12:35:12 -0800 (PST)
Received: from nixos.tail416d29.ts.net ([46.56.66.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e63626sm1678625e9.3.2026.12.07.12.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:12 -0800 (PST)
From: Mathew Kastrama <mathewkastrama@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Shuah Khan <shuah@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	Leonard Lausen <leonard@lausen.nl>,
	Mathew Kastrama <mathewkastrama@gmail.com>
Subject: [PATCH net 2/2] selftests: netfilter: cover IPv6 FIB throw routes
Date: Mon,  7 Dec 2026 22:34:38 +0200
Message-ID: <20261207203438.433842-3-mathewkastrama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207203438.433842-1-mathewkastrama@gmail.com>
References: <20261207203438.433842-1-mathewkastrama@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Extend the IPv6 policy rule checks in nft_fib.sh with a throw route for
the probe prefix in table 128. The rule lookup must skip it and resolve
the source through table 129, like "ip -6 route get" does.

Without the fix, the FIB expression stops at the throw route, the
counter for the expected output device stays at zero and the check
fails.

The test was drafted with an AI coding assistant (Claude, Anthropic).

Signed-off-by: Mathew Kastrama <mathewkastrama@gmail.com>
---
 tools/testing/selftests/net/netfilter/nft_fib.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_fib.sh b/tools/testing/selftests/net/netfilter/nft_fib.sh
index 25e13197f..a29596652 100755
--- a/tools/testing/selftests/net/netfilter/nft_fib.sh
+++ b/tools/testing/selftests/net/netfilter/nft_fib.sh
@@ -926,6 +926,11 @@ if ip -net "$nsrouter" -6 rule add pref 100 to dead:1::99 table 128 \
 		ip -net "$nsrouter" -6 route del table 128 default
 	fi
 
+	ip -net "$nsrouter" -6 route add throw dead:1::/64 \
+		table 128 || exit 1
+	test_fib_suppress "continue after throw route" veth0 || ret=1
+	ip -net "$nsrouter" -6 route del throw dead:1::/64 table 128
+
 	ip -net "$nsrouter" -6 rule del pref 100
 	ip -net "$nsrouter" -6 rule del pref 101
 	ip -net "$nsrouter" -6 route flush table 129
-- 
2.56.1

