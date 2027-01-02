Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873580;
	b=Y6XYgXvGPI/iBJG6uIbm/D1RmIpLwGZFqJ4+O3JhiMhLFEtXphgt0/HAfVzyuok/XU77
	 o5Cf8iJfHqe0SG0Dd8GFDWAF01BP+5SZl0+yxKU2fpNK+OoXpgxdIHiqEf8SrA/pJPIAg
	 yFaz5sHBr3BJ+49WXgbG9KHc0Us1/CWnbUrCWliBoWyI2byy3KXFppCAj2IUAm0+jozVQ
	 xMhlioHl0rSAydQ2foOajV/MhhZnyU6HnLf3cfraCvu7aihAco/2dfKcyJOPsYizrrlSy
	 G5KUdApLYeUJ1r1ZObq0QHY29IItbfyTOOLysYQ4xx+qvVXRdXhWhCEtZsizdf1Idnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873580;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=fokGZhdx8odfw8VVe21KXWT9Y5fYFBtWJaDXXMuYMdY=;
	b=xNVpZCwAkV5HuIrtXpJaa/XSj5us2RzJXNmLM2REpLzUByeKPWWMU4wj3G935l1W96j3
	 hwZznkhN4kfoisnkOHPbEe51KLFDhFIGYOJnMk94JxGhaH7MqZwJXjEZh04MQ3DicSady
	 fLIIxZ49uV44esngcjDtOlIOK+jwwz0Af2NizAahCOlCcNCwEBPycau4nvfIqMflQsoL7
	 K0HGZwwzmg0kgd7Ug6MOC1KaW6td5AdDWYRl9pTXwuZKYJRNdp8hcbP2o7mzwyhydBZTm
	 ORCipIokhhf6Wa+vwkuKJaMM39yE19I868UJhNcM3lMDZXDkwuMA1JE/XeAPZ5dcV1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BPMapkL1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AACC606A31F
	for <vhost-user@lists.linux.dev>; Sat,  2 Jan 2027 07:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AACC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BPMapkL1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798873578;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fokGZhdx8odfw8VVe21KXWT9Y5fYFBtWJaDXXMuYMdY=;
	b=BPMapkL1uwG2WNxYvsrRCOX9FEJ35cv+lLi0NTLGETFKQnHyM9CZJiyAZIbgEjBLz3zspT
	3L9MOg2fivhEUT15jSgrBrfApM3hhIV+2v1uIkESo9cEYZ6RXI7AZEhiubnZm2kSqyF5n2
	zRbnuQ9GCUVgHvheNufO0skAHeD3cZo=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-77-txCM4mN3ORSaOv3SVYM4hQ-1; Sat,
 2 Jan 2027 07:06:16 +0000
X-MC-Unique: txCM4mN3ORSaOv3SVYM4hQ-1
X-Mimecast-MFC-AGG-ID: txCM4mN3ORSaOv3SVYM4hQ_1798873574
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A8ADD180047B;
	Sat,  2 Jan 2027 07:06:14 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3FFEC3001D9C;
	Sat,  2 Jan 2027 07:06:12 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:29 +0400
Subject: [PATCH v10 11/26] docs/interop/vhost-user-gpu: fix DMABUF scanout
 description
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20270102-issue-4848-v10-11-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1416;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=h3CEs8pN/FPWW/AxYHyRzaxvU5gfUAxl1YscrEz6cwU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8v/gwMqmVm6eq24t0xOiXVGgocU+ppHIfH
 q+pix8SFP6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5dmRD/0To44sJdkfYm5pC8aRecq8te0XZSY60fJw+afnQCbbQRneuNkYf3USwF5DmFVJtZ5kMNR
 11JzG1NEKTtz1VIaERrZdUxnwnANWotEyd/GzabHjbsTjXF7p12Oyy1ju/wUjF1wDYaiEEe0HAp
 yWBhuUv8HvI+tEJg118i/yQPQKnhV2Ty2HhaHD+1IfODzIL2exZbeZR14G9MdQ8s+f/PoRb8+CT
 pGaDiqDQCzwv+Im17/tQVu1t698R5ryyTDmZOhjyoBhrdB2SGQP9mEtM97iIqf/lTXsGUBRiN15
 7EeQdXYAM/gysa9mM2FaRSFvyjpC5k7lDfBGgiqzMlvFpDbMbJ4+RdLOs4WfR+0LQ5ng0xEEi9e
 H/NI3O/qO1REW1gXwpPqsDGrYrO6Ze+mrlMnbs4wzy3LgnPCW86P20aFhU927cXQhO94T2tc97L
 vYs6ySL2mIZDgZFdv9pwu+PwHI6XhoD2T5qjdZLO1Y5VzzzbWjVmj8j63Gcr7NmXUDG16hIMGX2
 gDpiBM+msEgmZspzUZIrn72Oi0o5DDhoSJ7dmhBgwA/cocQkRWACLFkC6XsTyi8KOJ+blLLHmE6
 cKDu5AG28hJFKmbZXHaHRNYm+IyH4ngnFfZPE4KdvHtuyeLfsWmkDvCILEVoWH40dsTYSJ4sTMh
 KLU2tQ5pwaXkmaw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: SCGm-lQIH7uedpd66nV4FRrEVcxOWVcTAL4APwQNV-w_1798873574
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Fix the fdh field name in the VhostUserGpuDMABUFScanout table. Add the
dmabuf_scanout2 member that was missing from the VhostUserGpuMsg
structure.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 3035822d05c5..6e65a1b78741 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -110,7 +110,7 @@ VhostUserGpuDMABUFScanout
 ^^^^^^^^^^^^^^^^^^^^^^^^^
 
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
-| scanout-id | x | y | w | h | fdw | fwh | stride | flags | fourcc |
+| scanout-id | x | y | w | h | fdw | fdh | stride | flags | fourcc |
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
 
 :scanout-id: ``u32``, the scanout configuration to set
@@ -164,6 +164,7 @@ In QEMU the vhost-user-gpu message is implemented with the following struct:
           VhostUserGpuScanout scanout;
           VhostUserGpuUpdate update;
           VhostUserGpuDMABUFScanout dmabuf_scanout;
+          VhostUserGpuDMABUFScanout2 dmabuf_scanout2;
           VhostUserGpuEdidRequest edid_req;
           struct virtio_gpu_resp_edid resp_edid;
           struct virtio_gpu_resp_display_info display_info;

-- 
2.56.1.663.g77904e546de3

