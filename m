Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455423;
	b=vygffyMKpNRzNWIU5N0DzI93XFG7YpIhlE6VihqSWkJyw1moBghf1ZrRPRrJ5yLSqffB
	 X/hlxssPy7VTUMouqDgZuVhIgnE76rPT91U8EwAIU40qbulamjC2VdK4vkzEtD5zKUBYf
	 Y5Ee0W7gYpRgLnDNpDL+6DyDekZWnR5xKFzSI2Mb8c8XJ8AV347uK40hNItFGtJkTXNYN
	 PGCno6nZMnR/qUogaZFaoUQk+sPcG2fxOus39MZ3AYw89xFGgQCVgz3hOOZPzUdypul+0
	 RogKnF1Vkhva5noT22dQiaIAoV9JxFqQlpWZtov8VBGjnS1LNIJqVbIWxXEUMmSHgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=bReBptv1/dABA/AT7RySs5saz0M7GmHXHoS/M6R6G38=;
	b=nozIAp10wPnsOQZngjHUizvf5pXDQ2rUqy9sQLaX8mHM4IqC3k2w7q0B4Jh47Ktjyyzu
	 CCJGRu8EjoHqqAuisNjab3d9XN6u/qj4KrSE+jbvrioOBP8QXkT2BLHclFbFZnoQC5vWY
	 e83F3qRVMsjdfjmAMA04ssxNku9K7qAR4w66+LCfRbkBEXMQ8mBYrSO8RmnvOW6r4o7w3
	 FCwxKd/KgCbu5rKx0aFFVCdCmm6lGSt8Bb1rCvsDEKMiaSZB8NMynEukhYtCtG53QqVNH
	 OYL9Od84S+cr8tUAjN8W96kmvje+jFdLs4p8ZO4newv1Nv/y/LIWnJ3/BakAVxr5JOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhHXPn4p;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEF5606A32F
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 07:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEF5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhHXPn4p
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so838947a12.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 23:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455422; x=1797060222; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bReBptv1/dABA/AT7RySs5saz0M7GmHXHoS/M6R6G38=;
        b=FhHXPn4pT4uI4/OjQjcPjGVzHWMUIL7/825QKUY6yJT/EBs1q4mF4qNEsVB6zdejoD
         u3XP/OLmZgp0+tOvtmQnAO/LAfABXQE02fyuoNRTMOoAhDkZs+EQmO2N2JEjYk4zM28J
         s2VlbAGBwxxYhuZopGH2/7eQMysXEVC9zNE7kvGeckFon4KZOBqrs/QWx0bUzy0SpsEr
         cSb7hkNRzdlOJCQuJz/5lDeJ3ewnzuRj5ZQVb2vaHFAHhy9jwST2cZGYrcybhGamaNHw
         suwxLwDOhiWds4t6T9/nXFI0TMEwOgGWcNSXD4iuSMraSTiHbhn8gqyQSJED+E79YW5m
         4xEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455422; x=1797060222;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bReBptv1/dABA/AT7RySs5saz0M7GmHXHoS/M6R6G38=;
        b=EQOjEUySYN2sEqbpjzT1VpMQT0a2g2yGdEkLPKjxSviwllwwUPHj+lx0uuQqNC+WOn
         v/I0FegzTYZ4cy1D3I+XqKZtDHdSwL9zPrHgvXEW7cvwE5L2NdgerQeEvw9nEd/gvML/
         01nGXtw7k+D9ZJHnFSlE0HEBot/bzzQSH5cOU+RRCboiHvP8BB0w6Vf4utOp9GVNS2HI
         NQtLZxVcRDAZYdwBCdwGRgHglDGHecoRn4rMaUgzI1S0LJWs/g9DOgVJfUO0O+f1aFey
         +LW/ml6pUEtuJov0tLh5bTKXHfULp6TcBIZFuzeu6PbeMsmF/wp90vUgXghc33X5nil4
         Pl6w==
X-Forwarded-Encrypted: i=1; AL+hErEFj+bESZ747hdJs3Mq8nivJQ55XeSN97a2vjDEoLnOJL0cxPl3u6v54cO/0QxO7YOTs1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnJzzJI95OxFlfvqNkzHhyFZnzTGgHhTHczkeDmxAry5vMUasP
	FRmEUyZEs5C/wjAKX8iqEF8U0Xl2aYMyB/eZUnoA4XRd/fWpIWdU2KkkKW0b7Q==
X-Gm-Gg: AZFdTZehjw2TCSHVIFa5g92nq56iOpwo5fOeHhdvzIJk+liDD2RXVbKVX4kOOiUaF9f
	RtKfTEClcf/MXBZngxwGZMNqncwJZSI6bgCQKZPodw7gvdNctdBw8Utmhael2O6AwWyVOWWBxKJ
	C0hSVeIpDatvQ2RzrrIrlJZx/FRcykdEne/Rh4MtRo25AGJ8KV0Ud/KwzOGNRt/0Kj9NcD9eTc7
	wJ3JO29iIFVGIcBG+FT4S2keNHX2w3wjw0c1hJvlqEDgI2HSFq5/VtIUXKYDiWzBR0RYqwQ8Mqs
	609gRi7mbyNv9AeScL2lgPdPUj/FPBtKHg1l2drkawyYa3IDTz2KIiAtUd9F0yUlGOiWNg+WZbf
	l+7XlTmT6V2+asOVPLCVeXYkm7ZsOp74htj1O9yqYq0uyGw0bOT/dBITlGwREkqZkOkKwqF5NSP
	42pbRnyiMySpsefnew8sv4yhldfppCBzKdA258DRA6PxRD9+JRDBZ5IreqXUMTs1MVUAv+O9zO/
	JpAZal9GrKzS9Fd6NFCGgI2FPg7QUt3zQ2lKmI84H4J/AZXPRiChNDcvXk1/c4DXCr+xZCkFsfo
	gjdQ8QwIn+lCq0YnnhwerGdqV5/JGRkQuvS9J5dXBq3A7cVlERXFfhBRKUwh2Kxb14YaEYF52UI
	K7JtBlRiurUHfh2jY4SQBNhS7xOPOtehqiLC720e6fIE1AO+8k/No7GQT
X-Received: by 2002:a17:90b:4c02:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b5e0692b3fmr3664433a91.14.1796455422237;
        Fri, 04 Dec 2026 23:23:42 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm1595775a91.2.2026.12.04.23.23.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:23:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:23:41 +0000
Message-Id: <DNCMARIPV41Y.A6WUDZO6H5RF@gmail.com>
Cc: <netdev@vger.kernel.org>, <john.fastabend@gmail.com>,
 <jakub@cloudflare.com>, <jiayuan.chen@linux.dev>, <edumazet@kernel.org>,
 <ncardwell@google.com>, <kuniyu@google.com>, <davem@davemloft.net>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>,
 <horms@kernel.org>, <daniel@iogearbox.net>
Subject: Re: [PATCH bpf] bpf, sockmap: Stop the sk_msg verdict loop on a
 fatal signal
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261130113448.1325369-1-rhkrqnwk98@gmail.com>
References: <20261130113448.1325369-1-rhkrqnwk98@gmail.com>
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

On Mon, Nov 30, 2026 at 03:34 AM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> +			if (fatal_signal_pending(current)) {
> +				*copied -= sk_msg_free(sk, msg);
> +				return -EINTR;
> +			}

current can be a kworker. It ignores signals.
sockmap is unfixable.

pw-bot: cr
