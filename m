Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038500;
	b=dKYKp/Vh/JHZwlHWYj4SWlRH8BbWdGiIFYoOZsv+0rqgjUdwYv7lJUBpwozN64vQEcnC
	 5O/ywp4BQt6GjPKJYhuVSCfYeBOleJPKfoo87lAkadpyfHFab1kVHxMa09RUyILClLQxm
	 IdEtnhHnX9vlROJKyzAxivsB7anemRp5dtY7+bJklq1Ke2JCswkr0ewFQXDdOpudaB5bn
	 +G0FTnrqvQY40O6Q2cNzISvCRQ4dDpH2EiBXbT6UOvf8inavAqD1JVw6pI9cxHycoB1vp
	 A0uuCvFJ6Ime4It1KL9YErOVQsUF57b/9gOraw8y/ZonmmRF3hygNdUafM3HrS3xBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9RJes0UOy23qdmjbot6aclfkcl236wNc29ziYhZZaT8=;
	b=Ae/4EgPnffEMmDDJrqloAPy0w4XxbaKe39YEq2jT0yX++Jpdz7Nb5ZL5YfjWu+ToMjiW
	 Sd5ENdVqD+ar67W9kD08sDGnTD2JKFCYKep8jTwlYaboYgALguCgM+KVQE9Pl1699GGru
	 JYxeQByDxBlhS1Y9zIYjJ/mzi1sUK/GHkJOk3WOjrV1jbDe/iHFGkDpTuqWUPUg0Ixm9p
	 a2wWYhyo1EebiPGeWt8HdaNLmOA95VGPUplFHezhWU4fl5UvgwQKtAGOOAybL8keMdZX3
	 obYj7GskVOBEreVA9Eomp5NhS4XYM7DXfD59x5PStyeQGNc3uLsBGA4OqEib5jpdseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqPNAQXa;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AA8606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AA8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqPNAQXa
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5786e099cso9899870c88.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 03:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038499; x=1796643299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9RJes0UOy23qdmjbot6aclfkcl236wNc29ziYhZZaT8=;
        b=VqPNAQXa4tvVipq6J8vKEbbycu8DZQGEgt0bWya7/ZHJMqox4b2Yg/cS8et2X2EZ3/
         HxJiMfS9srEdwhNUe7Il/E4z+caxRYLBpE3JWLKdqnqIry8n0ElPGWphEIRNllWCBVko
         HUAVeDf25O5HFv5J4nVYZI86iT/l6pJ0f5kpNGiSC94+nuuEuHauLHu1q16P7Qsg5sUs
         0PnKl3by+GHZyK5D/VvyrI0UcrqzjNd2pJgQIdwYIU0dsvA+FmTNsptVccdZvbxeZNZa
         /QwVKzBT76VpNT3QSTgfg1WlEjCrgPE7dkPHZIf9hT6xuE+lYEvaBP45fKV0UtAjyUYr
         ulIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038499; x=1796643299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RJes0UOy23qdmjbot6aclfkcl236wNc29ziYhZZaT8=;
        b=ZoAjzhM3sFhQLRky5LqapJXJ6Rk95AXvaJqo6LUzSbY5rwYOxKj3y0u4PVY0kz6YYE
         T/8AZ9NoO4qgWZVR92KGDDAEUSpD8hHdDfiRj2vJW37cqfPXL9lMh1z0FOhXEwy+icAY
         usKjEKUVVOkOzjo8qtWNmEq0s3lYTQoBHuXXUxwIJ74VGH73mOtYNJgtnSzHHlR0H5y5
         1yRcAL6ys7yANjm42GL242rYIkUb9q8DFJuBST45FlNn1j2uBuvxvwodYJzPldiGOa5k
         MBRJ/KU2ncifuWpBbdPgXhl6ayR1lY00xMMYnLE/wX7YzN+uDHreAW0rVgIFlXafYysP
         1w2g==
X-Gm-Message-State: APuU4Z9NqoOS84O8b/o/aAi3FsZYHpSaLS5thmxqZNmTayoojyCmrZ/Q
	2vjmCC/tRvV8ZE6iIVBWYL61K4ctNZve2JGgsf4PxvVm7hZ82tCEYKUO55qZIQ==
X-Gm-Gg: AZFdTZdqlVevTAuNphC4hOjI4d35aCzYCdNhDoWYb2kn92E3P52V7984Jo4gtbFbiEx
	z9qfgWNvcwv4zSxYYD74zoSxSSVfIypT09i3Bb34HeL5xYjKycBkxTuYdx3G1yhaqT8IjCXzokR
	ALovBUCxp/22qI6DkKdMovBSCm5EWtfApSPnyLM7shYYiwaDrKgxZSkG2lWcHlYP3WGw+MmgB1l
	i6kqshBUMTjzNjwwhiRdgPxpKYTsmLGHmDk4IfIKE3v7A7FjAV8x0U+Oe1BealUegNxbXjhZcXc
	2QBC7X1EjUumwNIhBLkebhkwmidHHnYUsXueXp4y58QM25MVP0EyFITxf/DiZ2XDK8BmcaX6ebr
	HThMTcfGM6KfRt/Z9G7gj44OgjDrzpjL3pFEs663kJlGLSl9S1PPtgj8otbCqWRReFieES/H0Y3
	bahZXUkf1jxJOfC0DI1d4PWubTYkAGsqVksDgtLHPOSAK7lG/zXS+mVt8KLZGlHjHYHk780MIgV
	37TMvC7gcU/7zWBdijk/2uUjtimYrCMkV7TZgo+QazI9mHMoniY5RW7hwVFwSMwua46/AWBmY9M
	nClW2B/b1eWODS9D1PCM/d6p8WxkKfWlTw8Qil5mcLKHdln6XKxGkgfOo0PKHl79/XteOLZ+3fc
	1/4Ezq8QK2Q==
X-Received: by 2002:a05:7022:f907:b0:1b5:1005:682b with SMTP id a92af1059eb24-1b55689f5f1mr28804891c88.7.1796038498974;
        Mon, 30 Nov 2026 03:34:58 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm69577677c88.11.2026.11.30.03.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:34:58 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	daniel@iogearbox.net
Subject: [PATCH bpf] bpf, sockmap: Stop the sk_msg verdict loop on a fatal signal
Date: Mon, 30 Nov 2026 11:34:46 +0000
Message-ID: <20261130113448.1325369-1-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tcp_bpf_send_verdict() loops as long as msg has data left, sending at
most apply_bytes per round and running the SK_MSG program again when
apply_bytes is used up. A program that pushes at least as many bytes
as it applies, e.g. an 8-byte header with apply_bytes 8, keeps msg from
ever draining. With a redirect to a socket that keeps reading, send()
never returns and the task ignores SIGKILL.

Free the rest of msg and return -EINTR when a fatal signal is pending,
as the push error path does.

Fixes: 6fff607e2f14 ("bpf: sk_msg program helper bpf_msg_push_data")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 net/ipv4/tcp_bpf.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 788ce08eef4d..f62c3238c300 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -580,8 +580,13 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 		}
 		if (msg &&
 		    msg->sg.data[msg->sg.start].page_link &&
-		    msg->sg.data[msg->sg.start].length)
+		    msg->sg.data[msg->sg.start].length) {
+			if (fatal_signal_pending(current)) {
+				*copied -= sk_msg_free(sk, msg);
+				return -EINTR;
+			}
 			goto more_data;
+		}
 	}
 	return ret;
 }
-- 
2.56.1

