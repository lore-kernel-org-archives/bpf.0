Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871411;
	b=sfsyteqtF+dVUfWVKl18HtcZIP2YYMXLC1c/YpnnQ4w/zNgd95Rzktt1ZlipE97Goq7P
	 y+iXHQutjTtF2nRRsKa8p8dWptXQovSs5lrhnrxR0MsvN2lco4ZX+tazb8ilB7GJqO3av
	 StebOcBRioOozvHn1jo7sH75y5Lm0sZ1U1yWbzR7fL7jQD+OWcarjZvrFqLDcyFsFFEJe
	 sykVOD7PRMpcPkb0wCdcheTaxsSa/w6HIrO9h1pTJC6/8Qnjvmkw30su+YtS8HU201NKk
	 Pfrn5yp/CJasbOGseNrQbw0VROKTAZnWWCGNco3WlxOu2SR7K186w+B4s+7dweC9j4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
	b=B/d3d+DR3gx3YxheYWUgYPNNQFSMhpGgukaL7Dcr+FunozycMLGlHE0zR5dabmBYV973
	 Cjqpq7hl2Ost+wXChXhFUJOKTtgCRYAoaNPoa50j6boCMmOSD1Xm40uy2T52efZv8/UUI
	 nHl/dt7SDUZNG5VNcGDX/8/Pm6KfK60wXnULV/c2yGMzwCEBtHE0caBqCF7KZ68ZLi829
	 HFpjCCGGFUAr9xXSxCEfFaP/XdMRQRry0n6EOxI54TqisR/MhVD8xR0GxdpDJZNNgMglh
	 VQU+JKPIVw+bInWhXKwVT+O+wyjMiIaZlNmOR3jVj3o/R+z+RK08RHuzytm8LuwUtyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhWMEQNs;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDE0606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhWMEQNs
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8bddb1172a4so308430b3a.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 18:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871410; x=1797476210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
        b=QhWMEQNsdTCZPwNFW51peSM/vr0+JgE78JgTIfRMN7zy6yE3wCz/E1OWo0ZG2WWO95
         2hicgnqoCVBm7gmikpaHez3oW4GpgFdzWDmz1jvXrnsuMg5jmuGkXF7UMk1DI9isnTKA
         K08YnzTCchciMgH7aiezTdDXSn1WfcrrDR97kqEASKJjd+ZUe0izuFq/jCt94XF3mGtc
         c1AIE/jSgOnIrnJ394H616+fQi55yNmM12YV3lmCmyT2ovaz+8AwEsY5FTFV203L0aNE
         RHD9HwDt8oc96tbOOqTEVjkiin3sOdrCloEHyWwMjnlfTuK/vntW61whYCX8xc+I+o0L
         hZsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871410; x=1797476210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDb+k7B71FJUCw4kQRVDYfD863EF1n8sxNrr2PbcHp4=;
        b=yatTdrfMpq7bEr/PL9o84mGhhFnWzPU/S+23KlIXacIZ8Kc2MUQHUYCmGz0OfseACG
         JsSzD3kUvYECohHHfiOamdgIl+EzPuyZvjkyb9tIgHcptS35mIdjBV21so2R66Uu2ig4
         0Xz3CV8iXLJrc+OfcTX2gXujhB4P0dpGSmi6KL3zsvEf2aCBeJavxl2yMVOI6f8Bft3h
         llU+ESW/GITbGMpKpT6TiypeBjim+4XAiW2T+64QRB/XhkqA4SvNOoKyHZLL97BX6gLW
         EtNAasYrzuVMn7QFHDAarkYy6jlaUD1YHkvrm+bWmBNAB317x0OicyZPBiI3A7aLV/sC
         ioiA==
X-Forwarded-Encrypted: i=1; AL+hErGuTvryqytqImWmHR47wB9UgY6pbgFSb9XCwvdu/EQsQVR4fIdwv7xDz0fAu7vSXJVTzss=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8ZxNmAkBsfLnI05uoYyvAZRjt+pN+xKFX7V1cwYvOUYs2Uw4F
	T7mZzcanQX5FVyaYSNZnLO0h8BnJeUunNWf5ApB6i3Er2Y1jhSHGaLGB
X-Gm-Gg: AZFdTZdQb1qGGCxuOqivv0eGIXZ2V2B5/DkHWXTarP00cXUR0wRWXWAhXuDDWzYqykn
	QuoO9Uo+xcfqE2B9iaFTdM497YduPstadx7Xp+FlaotjvTSHniAb+MhUeuZYwxLWJfkWtl4n7ao
	toyAFAgIcyQ480+xddYKmypzEwYgeDm6guRpwG0ksTBDxrA2mF5KxX1IgDsqjZTqlWlzwK8o8ty
	O8pkkd73QFLvo3E2nL+5ppVcyXc+ywYrDH8qgDMlj9blwYnMV3WhZteT3dApaBEubPD3l9SW+Oq
	6oOBkTi482GR1XTqeG2ta+yNg6mVtuN3S/Y9zkkFB5tx4XiBp1MdlQQiDzIP7ibCm1PylwIgrPU
	8pQBLbjRGXx9vmjIjB+wCWVarQ1t27IGBnJOA/udx8qLPFNg8SQlCa9Bc9uiZtu93M+HoYjKmw5
	ZoztKm66e77b7gKyMjb0sXFnPlTP97Mof0JqBnwhVKWw6z0u8lvQK4cIXaBh2ZQqOCR/+rFErtv
	78Z7UfYbWupQh8gHpvzD6lZ2wkIVdVbvEuLXspxmAxb6mrLdPI7G4rL/27puncaYmAjA0hQrtbA
	w4lmaQRXRtCD/7Rhn7kAejaiWJBW/G0s
X-Received: by 2002:a17:90b:3c05:b0:3b0:9e2c:9b55 with SMTP id 98e67ed59e1d1-3b87f9342f7mr5245261a91.2.1796871409791;
        Wed, 09 Dec 2026 18:56:49 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:49 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Fei Shao <fshao@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] HID: xiaomi-elish: support the detachable keyboard
Date: Thu, 10 Dec 2026 10:56:08 +0800
Message-ID: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The Xiaomi Mi Pad 5 Pro keyboard cover connects through a pogo
connector to a board-level USB MCU, 3206:3ffc. The MCU stays
enumerated when the cover is removed, so a normal HID bind publishes
a keyboard that is not there and the desktop hides its on-screen
keyboard.

Power the MCU with onboard_usb_dev, then let a HID driver own the
four physical interfaces and publish native HID children only while
the cover is connected. Mouse and multitouch collections stay in the
descriptor. Detach waits for two valid replies a debounce interval
apart. Autosuspend is refused: runtime resume has been observed to
leave the MCU reporting a persistent TRX fault.

The USB binding describes the MCU supplies, the default pin state
and the optional notification interrupt. The board device tree
enables the USB 2.0 host and describes the shared GPIO127 supplies,
the GPIO155 pull-up and the GPIO83 interrupt.

On a Xiaomi Mi Pad 5 Pro running a 7.3 kernel, input appears only
while the cover is attached, the on-screen keyboard returns after
removal, and holding Shift across removal does not leave the modifier
stuck. System suspend of the MCU was not tested.

OpenAI Codex helped draft the commit messages, the HID driver, the
onboard USB device match, the MCU binding and the board DTS. The HID
work used USB reports captured from the MCU. The binding example was
checked with dt-schema.


Jianfeng Liu (4):
  dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
  usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
  HID: add support for the Xiaomi Elish detachable keyboard
  arm64: dts: qcom: sm8250-elish: describe the board keyboard MCU

 .../usb/xiaomi,elish-keyboard-mcu.yaml        |  69 +++
 MAINTAINERS                                   |   8 +
 .../dts/qcom/sm8250-xiaomi-elish-common.dtsi  |  69 +++
 drivers/hid/Kconfig                           |  12 +
 drivers/hid/Makefile                          |   1 +
 drivers/hid/hid-ids.h                         |   3 +
 drivers/hid/hid-quirks.c                      |   3 +
 drivers/hid/hid-xiaomi-elish.c                | 564 ++++++++++++++++++
 drivers/hid/hid-xiaomi-elish.h                | 104 ++++
 drivers/usb/misc/onboard_usb_dev.c            |   2 +
 drivers/usb/misc/onboard_usb_dev.h            |   6 +
 11 files changed, 841 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
 create mode 100644 drivers/hid/hid-xiaomi-elish.c
 create mode 100644 drivers/hid/hid-xiaomi-elish.h

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
branch: elish-keyboard-20261207

-- 
2.47.3

